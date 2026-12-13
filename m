Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165030;
	b=kbEirVvBumIvFi0V9dvgjtGG4tYCgkt1joLx3WE/CQleMp/l/TyqjsQWds09Kdi95sz3
	 VcRxKVd/bw8zv0dwCST8epxMtf/shkOaZNMwFipHMC6BHsaksKKZJr/IvoSIYsPmTtaQr
	 cuIyW6ryQg8CBIrSsn8X6iGyRryqeYCRiBwFZEMrRxeS4dG8Srl4XHczv6cay2TA1AuiM
	 uQPCZGSWjMtWW8IoD8IB2laFFmE0J0HPIHIwzbY1Zyp8TBGMiKRVVRs1Mndp/qVFUoc2p
	 fAMfTuGUTtMWIgO7WCblJl+WLSKs/27aXOFiCDeA2y092DIhvawHwYMYTAvRJ53D5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BEVw3k9fcO1WWRUNldUX4FdPCvDERzPwTpPrSzxGiaw=;
	b=zBOzg0GhOAEi+bq/B9W4q5tWtyrwDvDYLO3DyXDhsgAtlQxflz/64mHl7vav4uabSyh+
	 53YHj5qgClmAM+eirGeJF4P4fR9zriMTc/FPuZ1L2OfagNRAEuPli3U7qYn2F1mPZSX7m
	 +Y64Cp56SGfVLjd7j8ogEctuW91xrGFxIBFUmlUR2pR2S4nKn1evGg8mHAX694R36ig4I
	 WpPU7YkeudX73HBtIgFmFoIQaBrQEan8IuAi26F88swbD8kS4WLUkHHMR5JDFqCt7rf5Y
	 YT5P69H2xSfIrsvpk3bhBdNv65LcoR4t+G9YJsg+9nuGuH18DxhByPtjJZIbspn7hJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZVkBDml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A38606A32C
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZVkBDml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4931F00936;
	Sun, 13 Dec 2026 12:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165030;
	bh=BEVw3k9fcO1WWRUNldUX4FdPCvDERzPwTpPrSzxGiaw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AZVkBDmlQkFvAp2uiU6MhosFG8hFVRc/U3+cUU+OMZlzQ0oFQ1aOjf34BSU23csEb
	 wDR7UVh/w0pCiEWnCTTtyw+S7MCxXfEbfZllDadWrT1kMHrzW9MB4YSzi8gwKOAKHV
	 gsyf4C5hRB6oPc9yVzpR48z/ZPW9BKS7xeV8I46AJo2TwtfSgCQB52VTToniKD0ev5
	 rvC6B2ng0Q/uXFIEfj47fYK2g9P4K4zpgFXadM4+eBrgT2zcfEKm/OzSXkkjrZz8oK
	 H60OFpp2Ul2+vX9OMHI2lWH9HH705Qda9HXiB18BqdftMIkkXLDmxpBNJn3QfT8SlJ
	 XCbNQ+WOA4VjA==
Message-ID: <sashiko-outbox-266768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] usb: gadget: uvc: look up linked string ids at
 bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213121723.416792-1-vineet789thakran@gmail.com>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 12:30:30 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: gadget: uvc: look up the string id of an extens..."): 1
  potential issue (1 Medium)
- Patch 3 ("usb: gadget: uvc: look up the string ids of the func..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213121723.4167=
92-1-vineet789thakran@gmail.com
