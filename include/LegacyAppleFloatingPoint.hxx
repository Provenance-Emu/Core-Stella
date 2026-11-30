#pragma once

#include "bspf.hxx"

// The pinned engine already has a strtof/strtod fallback. Select it on Apple
// SDKs whose libc++ feature macro does not account for the deployment target.
#undef _LIBCPP_AVAILABILITY_HAS_FROM_CHARS_FLOATING_POINT
#define _LIBCPP_AVAILABILITY_HAS_FROM_CHARS_FLOATING_POINT 0
