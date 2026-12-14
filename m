Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248352;
	b=ztMpWt1KYkCoL6GnWe910YS9MSbsUPm2U8Cd5jtGrCd9Yndj8XsN3gM0/djGI5oFzEPH
	 Bz9S6k8zB+SGstaP19dMATiYZFiEMT3rUy436FxjpGmoCf7u+bpqVRyUZ+Mpcga2HhlgK
	 qC+sCApQVu1jhIMuDHLKIgk9oyqrBqHM2k4/uwaNkaLian9VGzlf2+ASEBrwn3xszuPcH
	 D3gHPXDeYQJmt7u4h7hwCoLmF5ynUfPxZijrV1BKT8IYi9zxjLWq1qa8E+a9Zp/HBGxT0
	 KsagQq/N0fhujUqCFk37IJ05aWBH/ZDXL6cTwrfqAJj0OIh4KUEAEuNZ8immKaw8QzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248352;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=9z02KPJOb+bm+2cyUfFvgLbLiZEeRMHuPN6RQlnQRRo=;
	b=NnoOIBbPxqjhXAvhGkf7Uynau/oapNepyaAWopzLM8/htnpa227sMlboYO1P6jfA6cdK
	 y9cn90zjVi7e0CYzjNxbkoklrSnXiQlJVOBeA+86HTkr5LTFiwdVgFQOY/sE9mH+e04pU
	 KCklmuZpqay/Mau31cwmk68hOU3YqRmPpIT3g4k33bLNIYSw/B0js2XwCAyz+tYkt8qa+
	 hhUYlByy9l0YhFQWlYBRt0MK2/G/AUrZRlCNJhbRdZR5UvwY7EAeIdjliPGDoevJGOcoR
	 RkSijC1FgcT54G+oC9zZMqUyXQcQ6tcc6Rz48oLkSaFikcsOUYqyOdwIoBFCnPMuvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=h3zeah57;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D973606A331
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D973606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=h3zeah57
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797248351; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=9z02KPJOb+bm+2cyUfFvgLbLiZEeRMHuPN6RQlnQRRo=;
 b=h3zeah573g0dUorQdWWjrIYWkNG2JcZdgI5pgFH296RMcPQIiTAfHH/ZxyFbHqFTK/388
 hAhx+RH460y9VL6l0X5Xd3HUqBVhBIRul/SNgx0e+vthEF3R10JWKLlim6A6OajlXt5Eo/l
 Y8l5wE6cRfSTDF/W0ZdgeUUAqO49ECOvmJwkQtkXTXCqip60Encc0uBGdl4B+X0IvnZkG1G
 r5r91ggG37t/ZhyOsdSyYOaq6LgCZoEze3UhVTEihuW6remNF2b1bekF/zoWruOzW2X+CQO
 uxlBEKj++kH0Mi4BPNQ8micTdvQpEesMqu+IzgkLXKKtmgugphJhiOp9icfg==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd4OZ-FnQW0hPk9p1-9syh;
	Mon, 14 Dec 2026 11:39:07 +0000
From: Yongjin Lee <contact@marulee.dev>
To: valentina.manea.m@gmail.com,
	shuah@kernel.org
Cc: i@zenithal.me,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usbip: stub: reject ISO frames outside the transfer buffer
Date: Mon, 14 Dec 2026 20:38:00 +0900
Message-ID: <20261214113800.1750-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
References: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
 <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sl7YMZq8cH
X-smtpcorp-track: SIwf-A9AZiun.6PHlZnUgPTTO.DdDeHgaSiWa

Hello Valentina and Shuah,

After posting v2 I traced the unpatched path on hardware. I am adding
the result here because it bears on the impact of this fix.

Setup: Raspberry Pi 4B, Ubuntu kernel 7.0.0-1024-raspi, VIA VL805 xHCI.
A locally attached USB microphone was exported with the stock usbip-host
module and imported by a test peer. The peer then sent one ISO IN
CMD_SUBMIT with transfer_buffer_length 3200 and 16 frames of length 200
at offsets 4096 + 200 * i.

Observed with the stock modules:

- In the traced runs the URB completed successfully and all 16 frames
  returned data. Every returned byte (3068 to 3076 per run) was sent to
  the peer from an address beyond the 4096-byte allocation that backs
  the 3200-byte buffer.

- One run sampled eight bytes inside each frame before xHCI queued the
  URB and again at completion: 16 windows, all outside the allocation.
  The peer received the completion-time bytes of all 16. Fourteen
  windows did not change, so the peer received memory contents that
  were there before the transfer. Seven of those were nonzero, and four
  have the form of kernel virtual addresses.

- The other two windows changed (11 of their 16 bytes) to values that
  look like audio samples. One of them had held a pointer-like value.

- In a separate run of the same request, xHCI queued 16 isochronous
  TRBs of 200 bytes each with data pointers at
  transfer_dma + 4096 + 200 * i, beyond both the 3200-byte DMA mapping
  and the allocation.

Limits: the window changes and the TRB trace come from separate runs,
and I did not capture bus-level traffic, so xHCI is not uniquely
identified as the writer. I did not identify the owner of the
neighbouring page. The changed bytes look like microphone samples; the
peer does not choose them. I have not shown a write to a chosen address
or a privilege gain. I did not rerun this request on the Pi with the
patch applied; by inspection, the v2 check rejects frame 0 because
offset 4096 exceeds transfer_buffer_length 3200.

On an earlier boot, two Oopses followed one run by about 42 and 83
seconds: a read fault in string() under usb_udc_uevent() with a pointer
of 0x0005000500050005. Nothing ties that field to the addresses used by
this request, so I do not count it as evidence.

The traces contain kernel addresses, so I have not attached them. I can
send them and the test notes privately if that helps review.

As with the patch, AI tools were used: OpenAI Codex for the test
harness and trace analysis, and Anthropic Claude to draft this note.

Thanks,
Yongjin
