# BonjourZeroconf is constructed only from C++ via JNI
# (nitrogen/generated/android/dawidzawada_bonjourzeroconfOnLoad.cpp), so R8 can't
# see the constructor call. Without this, R8 strips <init>() and the listener
# fields, causing NPE / NoSuchMethodError in release builds.
# @DoNotStrip alone keeps only the class name, not <init>. Keep this rule and the
# @Keep annotation on the class (same fix as react-native-vision-camera #3835).
-keep class com.margelo.nitro.dawidzawada.bonjourzeroconf.BonjourZeroconf {
    public <init>();
}
