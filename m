Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530564;
	b=QNJXMuBhPhypuT5vwxqGMaMleHW73PjfFLqA7bAY+Qvl5AmJrPVAr5PY3HtUd4CCHaww
	 dl1JkTY/KStP9uPdlFSq4VCF4s1p4SAbiKS/s7N/YEoCG2/SQBAMmGNoHJwCg+lG4X9/c
	 WEh2Bw2m5RJEwpdJTXquFhyHSYHFQL6efnQDjD0BIWF/G/h88sa0rGaaOcpgX0vvUY2lj
	 80eVqP4y9YG7mm4QjhsQGAQqkEGdMggLTRJRJhUVNCvnyC9ZIl8WdHiMZW8BBZVZ8q6GK
	 vUaBpHVhZ+l+/Eor5fjZAAZRVmHDw4nGDhc154/bT6a+I+5edmNLC/NmBbACP9VKx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aHBkI1z0UvsHFNdG8twslpQcOYo/f/hFVaGhZb+3qbQ=;
	b=VwPKXk6qRLPq3GNuAxxFzEGIz/XLGCymtWpq4fhuNG9ABS5OIzDqMwou5oJaipEzuaYH
	 W+jf4f8yku9NlORBGp3fDm5ty2862rnVetjqvIroBpa3BFEnvvl7z16nPvbtKBbN5DE+V
	 F3u2eH89hsqKiM/cQvhC670VJgDq999jnqrBApGxCNSZq2tdCFw9QWIU5QaAa9Ly9DUMx
	 2tCqRKNHnSQR4VJpFUjniLGWuraUzc1BQCqtoMT0Ns9TdPrY1EpMlhx+xF474zSQGzl0t
	 F8rZR2LpfJvYk0K5rjI5G0aliNb16JIUVcljf86SN2k/Yj50wHfmW2N9gl6KlRHznfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVNVDZHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE04606A31F;
	Tue, 29 Dec 2026 07:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVNVDZHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8B91F000D9;
	Tue, 29 Dec 2026 07:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798530564;
	bh=aHBkI1z0UvsHFNdG8twslpQcOYo/f/hFVaGhZb+3qbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVNVDZHzpFTbYJPJ2+RiamdJJV1wx1Gisby5jvwdUfQw9SXm4gzWOZtjxjl66BEWA
	 rKOjudr+nWQonQk85hvA7Vd2vkjxG624y1+nle3nIs5Bq6JzAxau7hBzJAiuqpAOFl
	 cdAGdMuK+DMnVJDvnkUWFNqQI34fejxzEyIslyxUM4sD4uB4UDvknOvx6L18D7AYCC
	 bRnCIM0LauppQPNRgHhRAVroMxX4t2OtIyu5OHZoLWmnRy/rhMbhZWqF7VSLw2BKGv
	 ZsqsMYVbO11vao6oR9iEI/kCxCH0+/JQRGgIt8sXu5/xAcSJFqX6ae/DiGObsttUZw
	 qB8cmNOdZLBfA==
Message-ID: <sashiko-outbox-291260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: expose frame-based buffer size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akash Kumar" <akash.kumar@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
References: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:49:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: gadget: uvc: non-spec dwMaxVideoFrameBufferSize exposed
  for framebased
- [Low] usb: gadget: uvc: missing ABI doc and inaccurate commit message
  for new attr
- [Low] usb: gadget: uvc: missing Fixes trailer for commit 7b5a58952fc3
--

commit 9f116b4aa098b3c3689c2ebdd0f03bca539bccd1
Author: Akash Kumar <akash.kumar@oss.qualcomm.com>

> usb: gadget: uvc: expose frame-based buffer size
>
> - Issue: The frame-based configfs group omits the existing
>   dwMaxVideoFrameBufferSize attribute. The platform usb scripts cannot
>   configure 4K framebased formats(eg. H.264).
>   The kernel keeps its 460800-byte default, and userspace applications
>   rejects larger encoded frames.
> - Solution: Add the existing frame-buffer-size attribute to the
>   frame-based attribute list. No new ABI or store handler is
>   introduced.

[Severity: Low]
Is the claim that no new ABI is introduced accurate?  Adding
uvcg_frame_attr_dw_max_video_frame_buffer_size to uvcg_frame_attrs2 creates
a new userspace configfs file,
streaming/framebased/<name>/<name>/dwMaxVideoFrameBufferSize.

If this attribute is kept, Documentation/ABI/testing/configfs-usb-gadget-uvc
also needs an update to document dwMaxVideoFrameBufferSize and its
V4L2-only semantics.

> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for the 460800-byte frame-based buffer size limit.
Should it include:

  Fixes: 7b5a58952fc3 ("usb: gadget: uvc: configfs: Add frame-based frame f=
ormat support")

> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gad=
get/function/uvc_configfs.c
> index 8a54a227a770a..86eea062a7048 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c
> @@ -2022,6 +2022,7 @@ static const struct configfs_attribute *const uvcg_=
frame_attrs2[] =3D {
>  	&uvcg_frame_attr_w_height,
>  	&uvcg_frame_attr_dw_min_bit_rate,
>  	&uvcg_frame_attr_dw_max_bit_rate,
> +	&uvcg_frame_attr_dw_max_video_frame_buffer_size,
>  	&uvcg_frame_attr_dw_default_frame_interval,
>  	&uvcg_frame_attr_dw_frame_interval,
>  	&uvcg_frame_attr_dw_bytes_perline,

[Severity: Medium]
Should dwMaxVideoFrameBufferSize be exposed in the frame-based configfs
group when the UVC Frame-Based Video Frame Descriptor has no such field?

struct uvc_frame_framebased omits dwMaxVideoFrameBufferSize, and
__uvcg_copy_framebased_desc() never puts dw_max_video_frame_buffer_size on
the USB wire.  Exposing it creates a permanent configfs ABI attribute for a
nonexistent descriptor field, while setups that omit it stay stuck at 46080=
0.

The 460800-byte cap comes from uvc_get_frame_size() in uvc_v4l2.c, where
uvc_v4l2_get_bytesperline() returns 0 for UVCG_FRAMEBASED and
uvc_v4l2_try_format() unconditionally overwrites fmt->fmt.pix.sizeimage.

Fixing frame-based sizing in uvc_v4l2.c (using dwBytesPerLine * w_height
for fixed-size formats and letting VIDIOC_TRY_FMT/VIDIOC_S_FMT negotiate
sizeimage for variable-size formats) avoids adding a non-spec configfs
attribute.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229073748.8218=
92-1-akash.kumar@oss.qualcomm.com?part=3D1
