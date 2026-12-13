Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191308;
	b=wAQwTWHBmNtJ1Glg8g8MiDClIaEIJ/vHlEKInqm4mD4jEhpL+h3KZjSRZEEk9hBCaNBF
	 CVURMYQ0/tvJ/aRaHIjxXNgiePJ10tRHT9Kf0SNK97xqb0DA0466jROZy3mHd99OFYfA/
	 daibMyQbbrehO4XGptocnnBOn+y3tnKH3TJ2wsGQd31++/0VcGi24iixC7xVZdik01y7B
	 7BYg8hfVUikIyb8ZZfERnl+r/xUdv4f/Jh3VCUpMHfJsxcMWeB5dUzySUI084lv32nsn0
	 H+qpiwPpIiscIqMT+HLUzA4lLc/ujfKBUFzdBV48YyGdiqPlPVoqA28aUP5F077/17A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191308;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=gVF8uGrTieqbbbOlPJ4CYh4Ee66C3XY3r+iP1uFkwbE=;
	b=GcYrhm+XZjN7949SjaXTmS19Kvx+Hc4VYIhUIW8Pewe0iR66MM4mpIIHqX3QpykCkLRQ
	 OiZxsA25sYwM/hx04NKZ/dl712CiAMK21uipbFZOTdkftU64Gz4pYuGmpl/dhKCKFoV/I
	 NrbRyJbCTkV6uDj0AEuVkltsL8GWMdDZ9M/MMeBT+0UlOCogmvBpbub+9EVa/k/OTKTR1
	 FiCJR5m1wJrFylIKTg9tD7bXsOwlj/+5oBWfROHHFhP8e4wqfrIskzKJZ8Ux7POR42xZy
	 h84IP9/GjWULty56GY5+tSsT0t4w4EY/ZJ0GL23YNR3MYmoI/mdkBYB05MCDnUp3PWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=BpiorGqj;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E77606A32D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 19:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=BpiorGqj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797191305; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=gVF8uGrTieqbbbOlPJ4CYh4Ee66C3XY3r+iP1uFkwbE=;
 b=BpiorGqjC2wNQJmjiOcl3tM9Ln8I0AJZVpmwDkH+ReHJiIZ/ID93vJeZ+TpmkSM+/UkpE
 M8TGmJ7P0ecqFclki+2z/8jAyd4wg0DXJR3WhZo4DWBWOtuMspzn5p5XSY+QmeFwAUTEgsr
 IRjacdGnhQ6Rxkf1EqRLOukGZZeBHn/ErfzibDftc88uib4IHcYz5pTpsGF00LqUtqwM8a9
 WPx049ISzBnWtmOgMZmCR/1Tm7x7oppX/cNiXBS+OXLz/dnj1As4XrUJ5yWMnnHdQ0mRvl3
 RBGzHArzD88O14PvQb9jugmEbhWz54feV7Dcyrib51YGbTfezXQkrmh/foig==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xcpYT-4o5NDgri8fJ-wY6W;
	Sun, 13 Dec 2026 19:48:22 +0000
From: Yongjin Lee <contact@marulee.dev>
To: uugzozefng@proton.me,
	valentina.manea.m@gmail.com,
	shuah@kernel.org
Cc: gregkh@linuxfoundation.org,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/4] usbip: tighten ISO descriptor checks and pad_iso error handling
Date: Mon, 14 Dec 2026 04:47:55 +0900
Message-ID: <20261213194755.2030-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <179705376184.2692759.18314132770948104007@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me> <179705376184.2692759.18314132770948104007@proton.me>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796szhyVuoa8c
X-smtpcorp-track: fInfygQX9iia.wl1oYN_aQ3p7.fSWoPgVuoNR

Hello,

I tested this RFC against mainline 09a36f3815fa2b8b490d085bd52abe1817fe9b25.
With a USB/IP UVC device, an out-of-range offset in either the first or
second ISO response frame caused a KASAN one-byte read in
uvc_video_decode_start() on the unpatched kernel. The second-frame case
first logged "pad_iso: bad dst". With the RFC applied, both malformed
responses completed with -EPROTO; the corresponding normal UVC cases
completed successfully.

On an Ubuntu Raspberry Pi 4B running 7.0.0-1024-raspi, a kprobe recorded
the first-frame UVC data pointer at the start of a 1024-byte URB plus
4097 after the malformed response. That kernel has no KASAN, and this
test did not show an information leak or privilege gain.

I also found a normal ISO SG regression in usbip_pad_iso(). A VHCI ISO IN
URB with a NULL transfer_buffer, two 32-byte SG entries, a 64-byte
transfer_buffer_length and actual_length, and one frame at offset 0
completes with status 0 on mainline. The expected bytes reach both SG
entries. This RFC completes the same request with -EPROTO because the
NULL transfer_buffer check precedes the no-padding early return.

Moving that check after the no-padding return, with the latter guarded by
(urb->transfer_buffer || urb->num_sgs), preserved this SG completion in
my QEMU A/B test while still rejecting a NULL buffer without SG. This
does not add support for SG that needs padding. I have the two-hunk
fixup and test logs available for review.

The offset validation also overlaps Sebastian Alba Vives's March report
and patch: https://www.spinics.net/lists/stable/msg927968.html

Thanks,
Yongjin
