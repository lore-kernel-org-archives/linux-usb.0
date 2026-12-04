Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344792;
	b=h4TWFgcGNrf85SoW/R8RTNnKYYHwyyzRCzYLqz2Wag77RTMtYd26XYbn0C1wBZsKrm/p
	 HiWPo0cf97Vr4PUEWh587ByTpBFoJIBVfJUXOr40/hrr0aNfmVS3MGwY225hLkd1TWjai
	 ebEXsd/6YUH3Ve+e5ztTm5Jto+FNWFabDcOJvuVpbtEsh0PorUt5w8NDAxuEW9uMND4ZE
	 JonDo6CZZpl093vk/CySaBV96dDu4Bz44p1+Atkhecrz9sPwb6qgTGI8RMeVIw7T4qmkr
	 5dhE56JoteJwgoFVY6HdolpYfhH7hyPLMZV6QTOXOu5pe6uVReNio1aisFRzr7qxyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IJcAE8NIOc5tFmUJdBZbJL4Iwapsl0xKzhcjDAidGaY=;
	b=H2qqWm2MYS7h8UVbnN8Dkjfql9luRQjjFxjxFIp+da/PLJwtA31HDmiAzabgPw2qXs41
	 NlXzRuuqotFQ+5kgkzjp/rtpljJkAtEFH5AAs0lP0ZwlwJacBF8xgquZwaSVHe8gQqzKO
	 K7na5NhBUHhse6hQYvccKl0q3uU+YGFl+b0NInMKKruHlKymh9/UlwHhQUJ421FBBG1JC
	 iauZMMtFUEwyGLh7Qy/v5vJZiTQLiX0z4CT80Euj9/lfP9g3xUgIiIF6clw3p7nGZ7aRp
	 R/iORMlFZuwkE6O33oXsl7wT05hCto4xoiNWog8tgx/FvK1B8L+3KEczztSSaIrVYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxQri8hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87F9606A338
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxQri8hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1481F000C2;
	Fri,  4 Dec 2026 00:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344791;
	bh=IJcAE8NIOc5tFmUJdBZbJL4Iwapsl0xKzhcjDAidGaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VxQri8hhBUNkdYrgNGjMbBCwwnISoOOd+dL5NeiGtxqXPwoYH5Y6sJDaE+HetdRE1
	 BF+C2tMmlJjhtEXALhgkp0AUooTnasRbGld5JvstyAKVlvSvKuzX3Mkh9gEeqXKnyh
	 BEVtO7i6w1jrQLxsiUpthCl8qGSiPAnzABx2jpZ8a7PCCGIOtoSuvZWVbH3tjHqY13
	 F3ctEP2i/k6bVbtmIX7rg5KKfvS80DRzrIXk75NTn7iNjrPu1CN/10SJg+xJrO+mrg
	 ILtWgSMhhlRAsqwEe5O2pGUWeabrUjirXpMyIOK3NonWkWFEueQQ0SmX7RB7XnSnPl
	 FXf0neN5WCTlA==
Message-ID: <sashiko-outbox-248841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 00:39:51 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 3, and 8: no issues found.
- Patch 2 ("HID: hid-msi: Move the ROM commit to an explicit app..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("HID: hid-msi: Re-init on reset during resume"): 5 potential
  issues (4 Medium, 1 Low)
- Patch 5 ("HID: hid-msi: Drain in-flight MCU traffic before sus..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 6 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 3
  potential issues (3 Medium)
- Patch 7 ("HID: hid-msi: Switch the RGB LED to brightness_set_b..."): 7
  potential issues (6 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and
4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204001846.3801=
336-1-derekjohn.clark@gmail.com
