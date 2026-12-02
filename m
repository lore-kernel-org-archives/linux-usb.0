Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231862;
	b=ZqSV2sRIbJ6x4D22OD/XrqN8vai9V0zjgf0fdlSQ4qw29qsUOipLxvIHYrIbqPddeSju
	 jRDxGWRfrQ3sSUFFofgdduc4qAqZm17rZeHdJmBK83LQIkZh3xl6gXhE9fckwhSe17BBA
	 525S7YgIfiVKSuui1vlOMStBM17S/c80J+Z6K+2jW5A9fcPExnSfa10PA5E+Fcjzlo18S
	 Bdrb0qUy8x+YoVFHN7NjQlo5vy32NUNtqIGjILYMGqcaW2szCef3+qUE5PilJl833bydl
	 DOX/DQqP3kBoDS3euy8HosAiuIgLD569x2SyY6fvESTF5s5wqxORVWWek4EYIwtCwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kqx4CHmYmsHWUduqDg6Pl2gyucOtECdgdX5TnqKujHY=;
	b=ONZb4ELpwgL1yaJ6uWkc4WZ7kBhHt1lfeAky6MipXIfHDgV0XAvkbXdcAzMZf7PilAci
	 4TG4uBpKepGgFc9vFrXbOYPZ1iMZ+P/dstlzGH0vehRZKaSSs2LHVg+M0FXyouEZtY/tG
	 i6FBVA9Eenba0D2NH5RZ0HGTN1BD0hu+0XZRHQWPFbNPkeIMkt634kQlhLmPWvJEJXVOk
	 ZvIypQ4T+EPRU/KU1wosBgD4/xH4Mt39NV4M/wULmwOPFKM8hjME0TMCf7YKhvH1Tvgq9
	 amTRfzoCmNtZFYS08bsleWRr6gMIuRI1Y+pil5AnjEy7eNLJWGiW1iMXFLtjNr4KGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nebvyZkq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E32A606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 17:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nebvyZkq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16841F000C1;
	Wed,  2 Dec 2026 17:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231862;
	bh=kqx4CHmYmsHWUduqDg6Pl2gyucOtECdgdX5TnqKujHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nebvyZkqAhxLZE/xJXaf53tJ5uCTJaj/CRgGwFXMMSw/PkWTaYnDXv/N6HwFoGfVy
	 ICJxauHlpZ8QtFOQrZ1ZYOPzCxdRJberaWttgI0GLFEYzpVFMDzJCIBpvCXkQ+xHgL
	 QkqyPp48qBOuypMA/0uk+1/aonAqf8lKBOQPXGVwA0PdrQo8DVC7Y0TNMy/v9V6ZdT
	 Mlu3e317h/512GVFY29+b8Zio09NNcOC/Rz95gL+snq60SOM7+cM8/HtjJvtCIzE1l
	 qLm7qOY0GYqR7A/g6/GpueXxBnHSaFVzapxfG6ChRN12O8zNRu+cfs40F47IjgKS6i
	 OttwwZB9iTiHA==
Message-ID: <sashiko-outbox-246317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/2] net: usb: ax88179: Make receiving FCS
 on AX88179A configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201-fcs-v3-1-6c355917b17e@birger-koblitz.de>
References: <20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de>
 <20261201-fcs-v3-1-6c355917b17e@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:17:41 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: usb: ax88179: Fixes tag cites 7d573278f9a5 instead of
  192c7b09608a
--

commit 79a991d773df39840a0525f70cb798b14289211f
Author: Birger Koblitz <mail@birger-koblitz.de>

> net: usb: ax88179: Make receiving FCS on AX88179A configurable
>
> Make reception of FCS on AX88179A configuration-dependent.
>
> In contrast to what the name suggests, AX_RX_CTL_DROPCRCERR
> actually instructs the MAC to leave the FCS attached to the end of the
> Ethernet frame when sent by the USB-adapter to the host. This was
> tested for AX88179A as well as on the AX88772D, which behaves the same
> as the AX88179A in respect of this flag, as this refers to MAC
> functionality and the AX88772D is merely a AX88179A with a different
> integrated 100Mbit PHY.
> For the older AX88179, the behaviour does not change.
>
> For AX88279-based adapters, the flag must be set in order to receive
> complete frames, however, the FCS is not necessarily usable, as it
> is only part of the transferred up-to 8-byte padding area, and for
> some frame-lengths only 2 of the 4 bytes of the FCS are transferred
> to the host.
>
> The AX_RX_CTL_DROPCRCERR flag has no influence on dropping of corrupt
> frames already by the USB adapter.
>
> Fixes: 7d573278f9a5 ("ax88179_178a: Add HW support for AX179A-based chips=
")
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>

[Severity: Low]
Should the Fixes tag reference 192c7b09608a ("ax88179_178a: Add
AX179A/AX279 multicast configuration") instead of 7d573278f9a5
("ax88179_178a: Add HW support for AX179A-based chips")?  Commit
192c7b09608a wired ax88179_set_multicast() to ax88179a_netdev_ops and
added the AX_RX_CTL_DROPCRCERR setup in ax88179_set_multicast() modified
here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-fcs-v3-0-6=
c355917b17e@birger-koblitz.de?part=3D1
