OK := [OK]
ERR := [ERR]
OK_MSG := $(OK) Execution complete.

ifneq ($(OS), Linux)
SHELL := powershell.exe
.SHELLFLAGS := -NoProfile -Command
PROFILE_DIR := $(shell powershell -Command "echo 'Split-Path -Parent $$profile'")
PROFILE_NAME := $(shell powershell -Command "echo 'Split-Path -Leaf $$profile'")
DOCUMENTS_DIR := $(shell powershell -Command "[Environment]::GetFolderPath([Environment+SpecialFolder]::MyDocuments)")
endif

.PHONY: all clean nvim clean-nvim powershell clean-powershell lf clean-lf autohotkey clean-autohotkey wezterm clean-wezterm gitconfig clean-gitconfig test

all: nvim powershell autohotkey lf wezterm
	@echo "$(OK_MSG)"

clean: clean-nvim clean-powershell clean-lf clean-wezterm clean-autohotkey
	@echo "$(OK) All clean commands complete."

nvim:
	@if ( "$(OS)" -eq "Windows_NT" ) { new-item -itemtype Junction -path $(USERPROFILE)\AppData\Local -name nvim -value $(CURDIR)/nvim }
	@if ( "$(OS)" -eq "Linux") { ln -s $(CURDIR)/nvim/ $(HOME)/.config}
	@echo "$(OK_MSG)"

powershell:
	@if ( "$(OS)" -eq "Linux" ) { echo "'powershell' is not supported for installation on Linux."}
	@if ( "$(OS)" -eq "Windows_NT" ) { new-item -itemtype Junction -path "$(PROFILE_DIR)" -name $(PROFILE_NAME) -value $(CURDIR)/powershell/profile.ps1 }
	@echo "$(OK_MSG)"

lf:
	@if ( "$(OS)" -eq "Windows_NT" ) { echo "'lf' is not supported for installation on Windows."}
	@if ( "$(OS)" -eq "Linux") { ln -s $(CURDIR)/lf $(HOME)/.config}
	@echo "$(OK_MSG)"

autohotkey:
ifeq ("$(OS)","Windows_NT")
	new-item -itemtype HardLink -path "C:\Users\alben\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\config.ahk" -value  $(CURDIR)/autohotkey/config.ahk
	new-item -itemtype HardLink -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\desktop_switcher.ahk" -value $(CURDIR)/autohotkey/desktop_switcher.ahk
	new-item -itemtype HardLink -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\mouse.ahk" -value $(CURDIR)/autohotkey/mouse.ahk
	new-item -itemtype HardLink -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\focus_app.ahk" -value $(CURDIR)/autohotkey/focus_app.ahk
	@echo "$(OK_MSG)"
else
	@echo "$(ERR) '$@' is not supported on Linux."
endif

clean-autohotkey:
ifeq ("$(OS)","Windows_NT")
	remove-item -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\config.ahk" -force -erroraction silentlycontinue
	remove-item -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\desktop_switcher.ahk" -force -erroraction silentlycontinue
	remove-item -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\mouse.ahk" -force -erroraction silentlycontinue
	remove-item -path "$(USERPROFILE)\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\focus_app.ahk" -force -erroraction silentlycontinue
else
	@echo "$(ERR) '$@' is not supported on Linux."
endif

wezterm:
ifeq ("$(OS)","Windows_NT")
	new-item -itemtype hardLink -path "$(USERPROFILE)" -name ".wezterm.lua" -value $(CURDIR)/wezterm/wezterm.lua
	@echo "$(OK_MSG)"
else
	@echo "$(ERR) '$@' is not supported on Linux."
endif

clean-wezterm:
ifeq ("$(OS)","Windows_NT")
	remove-item -path "$(USERPROFILE)\.wezterm.lua" -force -erroraction silentlycontinue
	@echo "$(OK_MSG)"
else
	@echo "$(ERR) '$@' is not supported on Linux."
endif

gitconfig:
ifeq ("$(OS)","Windows_NT")
	new-item -itemtype hardLink -path "$(USERPROFILE)" -name ".gitconfig.lua" -value $(CURDIR)/gitconfig/gitconfig.lua
	@echo "$(OK_MSG)"
else
	ln -s $(CURDIR)/gitconfig/gitconfig $(HOME)/.gitconfig
endif

clean-gitconfig:
ifeq ("$(OS)","Windows_NT")
	remove-item -path "$(USERPROFILE)\.gitconfig" -force -erroraction silentlycontinue
	@echo "$(OK_MSG)"
else
	rm $(HOME)/.gitconfig
	@echo "$(OK_MSG)"
endif
