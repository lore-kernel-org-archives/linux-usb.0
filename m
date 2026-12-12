Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083198;
	b=5B1KFybBBcpCzoonGu72aiF4V+n6AcbRn9JtUzYJRBkVpL/DSQYJoLKF3wQH9xlIiAFD
	 62bjxEqOabiXKoglA6Qi2PKtRQo9VRcZCKVecEVuK400KyTEhnAsC0cBE+Mmr1TBB+Bvw
	 rZIpL1MA5WgmehQG3YBuZxx39zGks8r1TUFpxh7s9RPJbsFRV5rYLXHa0N+FkkEGg4kvb
	 u9xSooChtewuZCOIIAmiD+nzXkltrmujoVA7snyHcgfK8Y/FJFLYaeXdC8Xlvqu+AXF0b
	 P+S8/gkYSbrC1MUXB6RdCMcEAFRtebMBscQkZal+jsLtb8omhpdo4Bu2GnZcwLHW90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083198;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UFPk8a/TeBDAQTnNr3srxgRSo9x5JSqYY62LruLmtF8=;
	b=MYTIEo+7t3stEquYQZMVAYTwOPczsRMW30ocNNaS6NDqXMHDjRasjPmSajpRN1tdqPTH
	 LY+urX1W62+EsG02Wphd7a7FIFmLa1l2EjZJNCv9MibG9/0bnVHiTWgvtP1j12BDlY6Uu
	 iRO109n4peNeHiRh52O0nDz/XhKTqSloGHYkGDgUXij5+5yo8d4gD/TX6dHq2WIjfGfCG
	 Zm4sQlNKdhRICblN2IiI1Z/xJTcyeUU5qxLKdsMLcn2589BZuvbODfDMXKEnU7E9wYeCo
	 kc4vLcJvYUTlgnvdin1NMNEq1Oy70OYLQWG+svJEuPykHG+RE23rpUNfMHcmx8GxwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=xG6CYjT3;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C75606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=xG6CYjT3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797083195; x=1797342395;
	bh=UFPk8a/TeBDAQTnNr3srxgRSo9x5JSqYY62LruLmtF8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=xG6CYjT3Pha9IZhorJ4xgFxfF5XrMzpuiffHWnXbXuH6fe6MeivVElSrDRQMlH6mh
	 Z9A6/yiU1xdjCoWdm2d6RV0hlWBr6aGzPYiloErpEJ5Q24S2QWM5YGz5DiRdbhdVbf
	 UfFK7GRn6Vzsqq+/eXtNEdUUrOGuSapR9vxGtGccVpf3bFE1tHE3Av9k2aniCRbc2l
	 HO3AbSMowiLH+hdAbLvfGeSMCShI/AzzX3AYpToPtjdsvQqs8+BVJoXZtsTSFPJeC8
	 8LJtuBeUJICnG3ZvaTEhXLO8B9InCc7R1+GTwEnUct5p7mEfTQSkWaE2wKmjgDOmUS
	 H7HoOI7FdaW2w==
Date: Sat, 12 Dec 2026 05:36:13 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>, Igor Kotrasinski <i.kotrasinsk@samsung.com>, Krzysztof Opasiak <k.opasiak@samsung.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH v2 0/4] usbip: fix residual wire length, ISO and flag checks
Message-ID: <179705376184.2692759.3157093445238577862@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: b0e3f4b955b0d40a9b4527d1c4b94e9f9d03eaf0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

These four patches close residual peer-input validation gaps across
usbip_common, vhci_rx and stub_rx when the USB/IP client and server sit
in different trust domains (for example, forwarding USB devices between
virtual machines):

1. usbip_recv_xbuff() narrows u32 actual_length to signed int before
   bounds checking, skips actual_length checks on OUT completions, and
   passes &urb->dev->dev to dev_err() even when urb->dev is NULL on
   USBIP_VUDC.
2. After commits 1897852293fa, 591c1d972d8f and 74a2287209a8,
   usbip_recv_iso() can still wrap u32 total_length modulo 2^32 on
   multi-megabyte ISO URBs, leaves server-side CMD_SUBMIT ISO offsets
   unchecked, and dereferences &urb->dev->dev on USBIP_VUDC where
   urb->dev is NULL, while usbip_pad_iso() returns void without failing
   the URB and corrupts outgoing buffers on partial ISO OUT completions.
3. usbip_pack_cmd_submit() and masking_bogus_flags() allow
   URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER from the wire even though
   the receiver allocates and maps its own buffer.
4. stub_recv_cmd_submit() casts signed wire transfer_buffer_length to
   unsigned long long and accepts USBIP_URB_DMA_MAP_SG on control and
   isochronous endpoints.

Changes in v2 (addressing sashiko-bot review on v1):
- Guard all dev_err() calls in usbip_recv_xbuff(), usbip_recv_iso() and
  usbip_pad_iso() with (urb->dev ? &urb->dev->dev : NULL) so USBIP_VUDC
  (where alloc_urb_from_cmd() leaves urb->dev NULL) does not dereference
  an invalid struct device pointer.
- In usbip_recv_iso(), advance prev_end by off + len in the USBIP_STUB
  and USBIP_VUDC CMD_SUBMIT branch (instead of off + act, which stayed
  at off because actual_length is 0 on CMD_SUBMIT and allowed repeated
  identical ISO ranges). Keep prev_end =3D off + act in the USBIP_VHCI
  branch to match usbip_pad_iso().
- Fix the Fixes: trailers across patches 1-4 to point to the commits
  that introduced each bug.
- Rebase onto current mainline (c7e6e95444f8; no usbip changes since
  v1).

Tested by compiling drivers/usb/usbip/ with W=3D1 KCFLAGS=3D-Werror on
mainline (c7e6e95444f8, x86_64) at base and after each patch, running
scripts/checkpatch.pl --strict --no-signoff, and running a userspace
ASan/UBSan test harness driving the extracted usbip functions with
crafted wire PDUs (including USBIP_VUDC with urb->dev =3D=3D NULL and
overlapping CMD_SUBMIT ISO frames). Not tested on a booted mainline
kernel with live USB hardware.

I cannot add a Signed-off-by line: I contribute anonymously, and the
kernel requires a known identity. If these fixes look right to you,
please take them over under your own name.

The patches, commit messages, cover letter and test harnesses were
prepared with an AI coding assistant.

faycalbaklouti (4):
  usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
  usbip: tighten ISO descriptor checks and pad_iso error handling
  usbip: strip URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER on receive
  usbip: stub_rx: reject negative lengths and SG on control or ISO pipes

 drivers/usb/usbip/stub_rx.c      |  28 +++-
 drivers/usb/usbip/usbip_common.c | 227 +++++++++++++++++++------------
 drivers/usb/usbip/vhci_rx.c      |   1 +
 3 files changed, 161 insertions(+), 95 deletions(-)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
--=20
2.43.0


