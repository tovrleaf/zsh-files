````
git clone git://github.com/tovrleaf/zsh-files.git ~/.config/zsh

echo source ~/.config/zsh/setup-config.zsh >> ~/.zshrc

sudo chsh -s $(which zsh) $(whoami)

Also, `brew install scmpuff` (in ~/.config/Brewfile): ~/.zshrc loads it for `gs` and numbered files.
````
