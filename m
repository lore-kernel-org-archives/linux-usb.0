Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283516;
	b=XJAbErMGHpULuT3vLsB/5STkgsDnwK7dUrlanY4pEYS034Yw0Q21UjJDp9ANRupwuYbp
	 uHD7oPa1v08bNOZqwga0YflitDoWiszpED0wgJJDPAaGujePAsgLzjKqng1R+WriPKdjU
	 H44R2lwxu5qFwQ639/mv+eEsfME6/yYWyow3wE3Vk8BBeCZ5E7iCS+XEVG56UIl1rsf4W
	 1uv9Izj2HLCZ9d+TJYIaYSleNcaKcD+GRTxLTrmlcg81e1tp2s4XUA+lAjIFBcaq9K42L
	 t91dytxilkSgBRvjO7YOG6HMMwuagPh7LJchJdo7acTrd1lep2L07BfhxZN4dKZBczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
	b=YVQho2WUcTK3rY/QozHxB9S9dNA0rzeHdtI4BxAvtFdsIBl4e1Xv0/2dfXnXtmnaGgkL
	 e0Ir1X1FZNpW6Z/Ze6m+Q5Sm4brzc39n9IWy4mMzP3m5aS/cgUcxdKfD2Wn7AE3sZ2pck
	 iGQyNn9S7MsQ1+O3MdM/4NUcpQgkXXhbuRFpe6+YKbqkAWkVrPl/DojDv2iqloNqOoza4
	 izlojlGKskWwerml58Rgpiker+ycld/b4+5/rPpqKYV4SjoSweTEiyufOO6ARxljUgqms
	 DJhu9FwftRomcpmlGZzY0pMC4H8fdK3Uf47GHFYBHoM/m+pTA4VHAPUsWHaU2pYFDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EC4606A31F
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 21:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr9vz1IX
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so8276999eec.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283515; x=1797888315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=Pr9vz1IXR6AUZq2hIGyQm0WOXtXUQu+6Pco+e2RzOhJt0gO3AQrS0LxuXpBW/iTdab
         uX+20FjZDuZPiRgs9ONFaoAv/4XG5CbeOR2NtCmWRVV68lmrVRLH3h6EpuNM5Ce+vyEL
         mUscsbO+Sa7wGvZ6GRKqG4urw9WY9di0U857hR29dD+Pvlmwe+/UbRLYppU4vQkMBhzn
         LDzHO06NwKviAVk2a6WvRlNqe/VvgKL/rpuZFyYEp2ysi7/tZv3db9oVEaa2YZiAXFHQ
         T4SA/oNvBQ8eCAPZd2xmSi41ndP5Mj24i0u4gS2ZtyqqcZpb3tUbeTfWiROYgUzX6J24
         BoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283515; x=1797888315;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXoLYAi6ghE8NArOqp2nFk67X9N33VQtWghDfKEjG+0=;
        b=qAoV84y0tSabVwyL9weHgg0RpGLng2lle8VufS0yb3O4yeB64HpYQoPMXCDI3jTPXn
         RhHAm4R39Ahj/8FCqeXLTVR1bN5xSazErrjQbJgHGWRUGN0WL5wdh1H1FNbm/kfi2uLH
         vhtsyVfB6/hJDWXHWbZe1aXo7//fAHVZRKznDKtEHvk+IRsurRloDw7I4ixnn887LohE
         TiQOtUvt7BJE/0QvOkKD8fD9qqQiiglq103CD0KzROEVHVZq0kaYinUJPmiEyvEFdVWX
         AL03/313xPEG381qRepjus12tQmqVrbg1qrTFkS4c7Dro+8pTUOVsfNIv1URATugRSMr
         Rypg==
X-Forwarded-Encrypted: i=1; AL+hErEpnFj1mxm8gXrbu1C4I8TQoRQZZ5MqHWKse6mmPfHL4EWy5BsmFLfs76T3GjoraA4bWBARNf220Bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFziAG0ePSJ+IDOrTGOyAcJAL2fFTGQ0zUUNL3RCVF13kqwjtHk
	VxqRKumi4jHrKxju4WQ4ij5Y6rI2OVlMnqjad46Blf3dtD/kFj4H1uED
X-Gm-Gg: AZFdTZdarswoKHlMOPUA7fEsQ1iAzoPyM1j02hvopv7vU9rZYny/n+WSf3cKKf64EkI
	dTevGRtoscAocW5fT226Ien3/uYM7PJnjATZGWZkdOn2pWVbMkcYXWQDNYAyimHh1Q1/re1RYyt
	apqliX/Sr63Obr+1ER2XnbxG8zZ2+17XYc4BY99gOH79/hy37BcrzCvNbWof96kOMbi3dA+2E+A
	v0xeP4tmc0RpVl7cwAg0lnpJWcKrdYzCidoiMqyl81LIWW0Idbutka4IhfKCpK1WLl7uZldy25s
	Oy5Dift4+NfWc3kn5l1p/h+9EGRQE2pAWUpun7f68peKucn/gFpYnjedGycpIhszFAxFeAceR5y
	gQ2oLfojIx+/N1kwF6kFSfflu29fRpUCVB0VRjbV7VJqfNBULLzM/TDq1ZP762UyChwm1b6SwEe
	JQhcyrrAZ67S4wT4zAty9TLUGTQcAPNnr4GxI5BE/4CpZuVsbOYIIBy2sOX/YMnlADyn55BPYJo
	yRdL1Atsr8534uhZ+d3IWf+YgpFmhGCXIjLmI9JLkVu5nZAW6SaFETwjAaL81UdYeAYgwdwMUyf
	0kxPKWtwWd9AqHCqDwNntl2o4V8hNW0cQw7rh/BdOS7Ygjm1z23u8T+XjMBypqNRbVs7Ux/EGfG
	NdQNZRJUUGMxpI1CKTy4Pcw==
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr440232eec.31.1797283515032;
        Mon, 14 Dec 2026 13:25:15 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30827605eec.28.2026.12.14.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:14 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Mon, 14 Dec 2026 18:25:13 -0300
Message-ID: <20261214212513.6929-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261213013127.3204917-1-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org>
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

On Sun, 13 Dec 2026 12:31:19 +1100, Alastair D'Silva wrote:
> This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
> A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
> and Radxa Cubie A7A, A7S, and A7Z.

I booted patches 1-4 and 6 on a Radxa Cubie A7A (V1.10), on top of
v7.4-rc6 + sunxi/for-next (c9700803) + Vinicius' sun4i-usb v4 and the
other A733 series this needs.

- A USB 2.0 flash drive in the lower USB-A port enumerates on ehci1 at
  480M, with no enumeration errors on ehci1/ohci1 and no
  clk_ignore_unused, on 3 warm boots.
- 150 ehci1/ohci1 unbind/rebind cycles: the drive came back at 480M
  every time.
- With ehci1 and ohci1 unbound, mbus-msi-lite2 drops to an enable count
  of 0 and usb1-vbus is disabled (PL2 reads low); both come back on
  rebind. So the host controllers do hold the clock, and 6/8 switches
  the port's VBUS.
- PL2 for the lower port matches the board schematic (V1.10, page 14:
  USB0-DRVVBUS -> SGM2576 -> VBUS of the lower USB-A port, whose USB 2.0
  pair is USB1).

Not tested: cold boots, a full/low-speed device on ohci1, and the
A7S/A7Z/OrangePi patches.

For patches 1-4 and 6:
Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7A
