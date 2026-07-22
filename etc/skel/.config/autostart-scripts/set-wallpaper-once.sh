#!/bin/bash
WALLPAPER_PATH="/usr/share/backgrounds/catos/catos-light.png"
IMAGE_STYLE="5" # 5=Zoom, 4=Scaled, 3=Stretched, 2=Tiled, 1=Centered


# 查找所有现存的 'last-image' 属性。
WALLPAPER_PROPERTIES=$(xfconf-query --channel xfce4-desktop --list | grep '/last-image$')

# 如果没有找到任何属性（例如一个全新的系统），则创建一个默认的属性路径。
# 这样可以确保即使在全新的配置上也能成功设置壁纸。
if [ -z "$WALLPAPER_PROPERTIES" ]; then
    WALLPAPER_PROPERTIES="/backdrop/screen0/monitor0/workspace0/last-image"
fi

# 遍历所有属性并进行设置。
for prop in $WALLPAPER_PROPERTIES; do
    # 派生出其他相关属性的路径
    style_prop=$(echo "$prop" | sed 's/last-image/image-style/')
    path_prop=$(echo "$prop" | sed 's/last-image/image-path/')

    # 执行设置命令，并将它们的标准输出和标准错误都重定向到 /dev/null，
    # 以确保在正常运行时完全静默。
    xfconf-query --channel xfce4-desktop --property "$prop"       --set "$WALLPAPER_PATH" &> /dev/null
    xfconf-query --channel xfce4-desktop --property "$style_prop" --set "$IMAGE_STYLE"    &> /dev/null
    xfconf-query --channel xfce4-desktop --property "$path_prop"  --set "$WALLPAPER_PATH" &> /dev/null
done

# 以成功状态退出。
exit 0
