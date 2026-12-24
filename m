Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113175;
	b=WMhdx0l9cYQu04qnYEzoLMzwZI1iWrRpKfrjAZGoDCTraR2i52I7JRwni1GXQB+DQMev
	 hWXcui4gjUsWIPeBwkOJJqwyf09jiD2rOPWfWrPGwDzGMWr+L4q4PhOMV2GjTLK9oYW1z
	 G8c1J6t5XsHl16Yp/IEp8CXtKeTKC8+T3ESyo+D4hbc0N5V1PbRkQOriSO8jLBDvBsF07
	 2nTp6NRX8gTn8zhqV9Pc46KOZPw7sDHxhFD2bN5yv8kDRvuOOGKho9gLOLk9RwkA0kDIH
	 owbQKxMyXPbJRl2bbfqzXe1zuiyF4fjVQpt3eFUjeHfEg2rtW+vXM2kvf4HHe8jOD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sKO54a33jxpCW2JxL3gYz9b9kPs/RNNIF9PaicpbdXE=;
	b=gSrqs+EsO2DTnGs22krOfz3d2lYah/CFfBD6ErAZlakkcaMvxgdv7e/7dqqFGI4ADCiT
	 DJuTMInuzL+aiv1JZwrSNaMNpYTBS9ef/Jiye+ggsdq5pB02DhdbnTN+bpxsyhU8ObiUi
	 7dWNlDp41t2O7DGeE9Ojvm1dLmv+PzG/f/qxRKhsDhmf25xRy23kp5U3oWdUZXa+VlQZR
	 rC4acoDxYn700jSxi4esTgN7BzRLO3suFsh/9m83cXtJyDhdqhwzR2q/IWX+Ey0oBjjKW
	 pNQe+009EcBqPgoFgPtgo79ax5nrUCTXBFg25NFBu9ZFQDnnFBr4tDKUAu4Fl+GN1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyw6fSbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08D6606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 11:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fyw6fSbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA7C1F000D9;
	Thu, 24 Dec 2026 11:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113175;
	bh=sKO54a33jxpCW2JxL3gYz9b9kPs/RNNIF9PaicpbdXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fyw6fSbHnQlMhgz0XzDLL9KxfBI8sfiNpW5QEFbsyQQl3V9Fj3DSAEiP8a5FmyZ9f
	 kVbrahAswkPFHHI/SWDJiUkP2C9CPzV+dlTUxU2RDfDKpfW+BA3qLFqtREhZu0/iBQ
	 lEGwqUQEAA9ZEokO0w5f7VROHlc1l6V6rUdvtGiC5DuL8Nti18PLp6LfRu9tA/CD0z
	 8SEkMF1oXhiSZdBSVd9w5nSQj0YhoQmqcBQNploqWnhukesLd/vewjHUIDqAK6yXU0
	 7ewbuNwwYEp1GO1DVqQ/2ptvVSiJdyPctVpbhTmg0prTuLdqWxoU6G1l500yDoNF7n
	 fHiKFLhM9MLJA==
Message-ID: <sashiko-outbox-287262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: usbtest: avoid a divide by zero for isoc endpoints
 with maxp 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179811253157.3896389.18078345190041347404@gmail.com>
References: <179811253157.3896389.18078345190041347404@gmail.com>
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
Date: Thu, 24 Dec 2026 11:52:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: usbtest: inaccurate test numbers and USB core notice claim
  in commit log
--

commit 8eb62c72dcef97f876c412047e2b783fc8784b8e
Author: Alex Guo <alexguo1023@gmail.com>

usb: usbtest: avoid a divide by zero for isoc endpoints with maxp 0

This commit adds a zero check on maxp in iso_alloc_urb() before calling
DIV_ROUND_UP(bytes, maxp), returning NULL when an isochronous endpoint
has a zero max packet size.

> iso_alloc_urb() computes maxp from the isochronous endpoint descriptor
> and multiplies it by a packet count that is at least 1. It then divides
> by it with DIV_ROUND_UP(bytes, maxp) without checking for zero. The USB
> spec allows an isochronous endpoint with wMaxPacketSize 0 (the usual
> zero-bandwidth altsetting 0), and the USB core only prints a notice
> for it when parsing the configuration.
>
> get_endpoints() can pick such a descriptor for dev->iso_in or
> dev->iso_out, so running test 15, 16, 25 or 26 against a device like
> this hits the division by zero.

[Severity: Low]
Are the test numbers and USB core behavior described accurately here?

In usbtest_do_ioctl(), the isochronous tests that call test_queue() and
reach iso_alloc_urb() are tests 15, 16, 22, and 23.  Tests 25 and 26 are
non-queued interrupt I/O tests that call simple_alloc_urb() and
simple_io() instead.

Also, in drivers/usb/core/config.c:usb_parse_endpoint(), the dev_notice()
for wMaxPacketSize 0 is guarded by !(usb_endpoint_xfer_isoc(d) &&
asnum =3D=3D 0), so the USB core suppresses the notice for zero-bandwidth
altsetting 0 isochronous endpoints rather than printing one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179811253157.389638=
9.18078345190041347404@gmail.com?part=3D1
