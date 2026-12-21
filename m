Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862915;
	b=MgkNv4jxb87KlGlYzcmMCpW+5/10du33Wsn7/Y+E259F8XH9Bpx5sVrwWbSXQNPCGoB8
	 mNz5Oe1OYhKLZH3ApTIjCoDtzzKnl8NoVkZQ5eU7hWRO4aiy3e5sX5wHevchAhGly+aWT
	 yv4ASjblyaui4P3syFrwc5jPVer/2e9Qm2EGIY8yO4ym6kY2y9kyq/0vl34i5ugr1/liw
	 3BOvNNVZbs5l7BVbUxVsqGIIc+LoPcZXFRslQtO9MI9pDNvTMBb3gZKbL25qBpztjsvrJ
	 w9R6VUlNh3w3I3kHnr9yjfKTtN3zQaBpYPaIEj9S1PwnBKYKSoSKYU0JGwKPlAyqDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6RoqCbWSQ24pikVslVDz1KsfFQL++Kr9oYf5GwqmarA=;
	b=2Gc/6dBQ2frYHqf7sz1jTzJC6fLumrw254lvARcmKYP/qJAnb5uuVWNS0a/KeZZau8Sv
	 g+SePolrWMEObuyfFc54KDwR01R34OuPxRFcJAseeIi7b1m1aBYABITUFqceDYFpS7r9+
	 mPM9+bnki2krNGuAjWrGQhFAObhIq+o3hiFc2hvfWGUsrAGewgXPh8QWwdwp7Y4PDKFG8
	 elHC+IQtBfAGbsORCFCNEogufSUdZscGMQUDxQOfpLpICJZEHf2ZTRK+H5CPL7nFQ0xPb
	 hBO98TJ61ypZKPXpQ7uND9tl3pedxpovIV8Pj75TBKvDnf9TLr2x1f8B0OTMPv/qPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KBlsHIt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6881606A334
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBlsHIt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539731F000D9;
	Mon, 21 Dec 2026 14:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862915;
	bh=6RoqCbWSQ24pikVslVDz1KsfFQL++Kr9oYf5GwqmarA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KBlsHIt/AUpZ+DT6gTopjSQMhV7P8MKwxvkW9/bqTRQzHCUGDhF6gYkKagGKrZqof
	 fbpTnvjNz1KRhGIklP9asiXU8auwI6++tYIkPNMFvQLWMxOxcQm3ZO0Kqlws9WOIKj
	 aabBydqDjFd5u19E5+sYzmOe7Ee7SUyBmshdUnHsh41kGvfHaBh9S3UBjFVTTcSGgM
	 RJEEzqCyN3Tnvcrk/r1gna8DNIue7CJPrWo4hRetQEWAz4kXU3ApoVxgbyAHOr3D8V
	 vuNG5rfzsNBBYStSd0R9eDHinOumBS+HnxzduZogiFpMaugPVMUdxAyMqSyqeO80SE
	 VPkstkxOqNfiQ==
Message-ID: <sashiko-outbox-281796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: usbhid: Prevent buffer double-free in
 usbhid_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-usb@vger.kernel.org
In-Reply-To: <20261221141045.4115916-1-lee@kernel.org>
References: <20261221141045.4115916-1-lee@kernel.org>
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
Date: Mon, 21 Dec 2026 14:21:54 +0000

> Because struct usbhid_device persists across start and stop cycles,
> usbhid_stop() nulls out urbin, urbctrl, and urbout after freeing them so
> that subsequent calls do not operate on stale pointers.  However,
> hid_free_buffers() frees inbuf, outbuf, ctrlbuf, and cr without clearing
> those pointers to NULL, and usbhid_stop() clears HID_STARTED
> unconditionally rather than returning early when the device is not
> started.
>=20
> If a HID driver invokes hid_hw_stop() twice without an intervening
> usbhid_start(), or stops a device whose usbhid_start() failed after
> allocating buffers, hid_free_buffers() frees the same coherent DMA
> buffers and control request allocation a second time, leading to
> dma_pool freelist corruption and a slab double-free.
>=20
> Clear inbuf, outbuf, ctrlbuf, and cr to NULL in hid_free_buffers() (both
> usb_free_coherent() and kfree() safely ignore NULL pointers), guard
> usbhid_stop() with test_and_clear_bit(HID_STARTED, &usbhid->iofl) under
> usbhid->mutex, move the HID_QUIRK_ALWAYS_POLL cleanup inside that guard
> so it cannot race on an already-stopped device, and clear HID_STARTED on
> the usbhid_start() failure path so it cannot remain set if
> usb_autopm_get_interface() fails.
>=20
> Fixes: 3d5afd324a4b ("HID: fix oops during suspend of unbound HID devices=
")
> Cc: stable@vger.kernel.org
> Reported-by: Alexander Trafimchuk <atrafimchuk@google.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221141045.4115=
916-1-lee@kernel.org?part=3D1
