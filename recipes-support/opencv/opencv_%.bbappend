PACKAGECONFIG = "png v4l libv4l python3"
PACKAGECONFIG:remove = "dnn"

# Build only the main OpenCV modules: contrib and its 3rdparty data caches are
# not needed for the Python scripting bindings and would pull multi-GB git
# mirrors into DL_DIR. Keep the base recipe's patches.
SRC_URI:remove = " \
    git://github.com/opencv/opencv_contrib.git;destsuffix=git/contrib;name=contrib;branch=4.x;protocol=https \
    git://github.com/opencv/opencv_3rdparty.git;branch=contrib_xfeatures2d_boostdesc_20161012;destsuffix=git/boostdesc;name=boostdesc;protocol=https \
    git://github.com/opencv/opencv_3rdparty.git;branch=contrib_xfeatures2d_vgg_20160317;destsuffix=git/vgg;name=vgg;protocol=https \
    git://github.com/opencv/opencv_3rdparty.git;branch=contrib_face_alignment_20170818;destsuffix=git/face;name=face;protocol=https \
    git://github.com/WeChatCV/opencv_3rdparty.git;branch=wechat_qrcode;destsuffix=git/wechat_qrcode;name=wechat-qrcode;protocol=https \
"
SRCREV_FORMAT = "opencv"

EXTRA_OECMAKE:remove = "-DOPENCV_EXTRA_MODULES_PATH=${S}/contrib/modules"

do_unpack_extra[noexec] = "1"
