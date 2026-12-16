Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407425;
	b=SYM0ZgxL/h63bg8cD9HIS9mdGZTZLTvVJKot2WjPUOjx39LPcS7pB7Zq/D/RVqCzYjoB
	 fLAeHA3kKmP4HQ6YJFpKqQVF7VRkypTYqfoYHgYun/Y2aqeGc6ezHjvs7PpILdobqgWVC
	 FeZSGPnNmAy0AdrVHpTXy/oxgluSSK3+jZ2f+IMcKqLrcds+biCB02nPBEVxbahM9sKFi
	 AuLcaPC07S+6IFMCc0GDp3RZ72vUykGae20QKP9sf276ASo0ausyosN0O9vdz0SpKZmZt
	 8l2a2G5W1724lmlj0d2YFc7m22v85c26ej1ZwXUsW+lWSEcji6NjbOQw+b5pcHWcKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SQ43G5ZQeXCH2pwyc/6cQ25uY00m2hGJv620USpg7Rs=;
	b=usB4VWg7jUNWE12JpsDyVjgDYKGtMoEc6uDmv2lCx+2F3K/ZIlC1sZjzJ+cELR8dBbjx
	 8p6nbBZn2cDX2A5b15BbHuFrijsF0DUA/pQoUQJLzrEExUXMMpNrG3dQ/QMAD7HwCJDy4
	 KCH/5bd+FVWp0e+D7yjiYQSBXrlwYl/rHQlOOrWXsZZ7UTxlduuIosQ8jVBA2FbNh7aTU
	 8LKLOUhUZo5F1SLQIl19oRBE8b8ku+JT9Z/d7qNLD8x6HIp9UROkp6V6FSYgPq1ISF0uM
	 LC2XBh6Ruh+g6QGZsQuc0uXhZJiJ5xsLNrrBDsB5VIJ/cMZxTOeG5WNl1JHR2Z7heYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COhoryqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643AC606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 07:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COhoryqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16F21F0156C;
	Wed, 16 Dec 2026 07:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407425;
	bh=SQ43G5ZQeXCH2pwyc/6cQ25uY00m2hGJv620USpg7Rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=COhoryqDs2EVANBij6ZKXkLccwcQ4h9yx7jUZ8EGRwGczjazdP+P1AXaizs7FZ0Hi
	 ftn6aXJeu/9dOK28Ojf6dep2BBshzJnBqBiIj4gPUx0QOLEGhhWi/E2LjwKPx5YC0n
	 NHVcgRu0Rmjmtr4u9Z/z5qF1g1jPnhZ6nx1manKgXYf5LVdc/RFVKxnccqBwXeFgkr
	 MHFZC7XZ+jKeXUN5XK7r0/Umb7B4WTeJTZguYa6oA9qtxUvOnNYebxOK87QRfTETV2
	 F32ihaDSRINb6hKydgWCPZpUE46ohAYM2uYPWMTmm6fxw4uMZAmwUuncG2S7J6OPnj
	 B1DVdUThee4UQ==
Message-ID: <sashiko-outbox-272405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: defconfig: enable the AX88179 USB Ethernet
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-defconfig-ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com>
References: <20261215-defconfig-ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 07:50:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: defconfig: missing Fixes trailer for commit d7e3ce733ae3
--

commit fbe84f05c017aabb01027268aa82a676eb3742e5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> arm64: defconfig: enable the AX88179 USB Ethernet driver
>
> The driver used to be built because its option was enabled by default. In
> net-next the option was renamed, and the default was dropped on purpose [=
1].
>
> Enable it, as the Ethernet adapters of Qualcomm RB1, RB2 and RB3 need it.
>
> [1] https://lore.kernel.org/20261113190535.0e74cbb7@kernel.org/
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This restores the AX88179 driver in arm64 defconfig after commit
d7e3ce733ae3 ("ax88179_178a: Update driver name and information") renamed
USB_NET_AX88179_178A and dropped its default y.  Since the note below the
--- separator is stripped on apply, should the commit message include:

  Fixes: d7e3ce733ae3 ("ax88179_178a: Update driver name and information")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-defconfig-=
ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com?part=3D1
