Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861385;
	b=zRivUpeO/tni2YE/i8MHpM2privP4+YIGG6TyX6MTKksO0CMPi9mGVIQMHprMk7O2Lpd
	 FPMLkZjrol8XUC7GFX9/e/Z055EEpEXM//OxAA/zk9i/yVOsaKBpM/ANtj+KJhiCy7xZX
	 PxskOgeQ/9dn62plk95qyO04jOsKPISXIOJfscJKUnc9HA3WTxIBixEDOepG/8zCGMR4t
	 6pCQHPxBfyWtsOzgFFndqJdG/unWhWHfImsi59n8tshbLS3T8WsR2vCjTN0P5HC5WDixg
	 PTIxZPDbqv9R6m0S1JjGNfjfoqx0kP4PP6q8y1jnlZU58NhEpy7Yndnuk5Ffg/1Z90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QgA18pWsq18UOY/1NxWB6gXJ3ZZ2BxhZzFVfIkmjNuk=;
	b=M/B+CjDdI/477BxL0geJtOA+AWIz8sPVLeylnAyy38ohY1WG74YBN5mXjdyiZghsBh0I
	 rwbQMeDDa/uaSBQeOyzKy7S3nu5A+Mv4ToSidvSpvamvbtLsicVb27IaD7OHRCK8n2gzu
	 1eISruR1gEAi3BT/TOVX2v9FgW6on5zidNsPCpo++nnbCJ3YS/qeFHT79ISyOMCIFowVL
	 //dJQEelu9ZfzD+sQRmoISDuoj35IBIUbKshHPiLlPhBR2KGqszh0N9G1HQtyJvmaaWi4
	 2Af9EKezjXL+I9NzrecWM+UBmpAthafTGvPoyUjasmXDE2xGXJKCIIFQUeYyQqt43Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=dc8t71r3;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820DC606A31A;
	Mon, 21 Dec 2026 13:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=dc8t71r3
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 48c35298f8b560c84ed462c5;
	Mon, 21 Dec 2026 14:56:07 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797861367; bh=QgA18pWsq18UOY/1NxWB6gXJ3ZZ2BxhZzFVfIkmjNuk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=dc8t71r3AEnPAluYfQpx1aqLPZaYbc7sy6d6CCcbDNqiI9geeZJx2Bcuyxy0xo5rh
	 BQ5C33A4gK0tUFGLmA9iAq/uSyhbAFPx1szu1NbgQeIPP8EwlXYYVPNHLAipIn0O3q
	 kJkCLjZ2bo9svc4jweZmIWdqUaMfsxKMq9W1zT0d7PMlFNc3Nhf/pQtaOFPC5uqphO
	 nms6h65q18RKxDj3FocOR1fYmxOgmVHlzVPUS38xhKRil3hpMPBuwLtTbm1y2ZH71j
	 IHw+jojEKfyxd9xN/jceTguYGs2oNmVro3E9PxtBZp4UdJTvi+q/SxtWDawmSxxspL
	 ANeUkB5ynoSDQ==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-5dfd47847-m8lsd (szn-email-smtpd/2.1.9) with ESMTPSA
	id b749ce86-c1d3-4692-b8fc-d328b1f2e897;
	Mon, 21 Dec 2026 14:56:05 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for ShanWan pads
Date: Mon, 21 Dec 2026 14:55:54 +0100
Message-ID: <20261221135554.86912-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221112511.3c2bf8bd.michal.pecio@gmail.com>
References: <20261221112511.3c2bf8bd.michal.pecio@gmail.com>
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

On Mon, Dec 21, 2026 at 11:25 AM +0100, Michal Pecio wrote:
> Windows reads 255, not 9, and then everything, only if it exceeds 255.

I just triple-checked with QEMU to make sure, and I see 255 in the
first read, but in the second read, Windows 11 asked for 9 bytes and
then wTotalLength. This is what it sent to the pad in 045e:028e mode,
the same on all three plugs, except that 0xEE was only requested on
the first one:

  GET_DESCRIPTOR device         64
  GET_DESCRIPTOR device         18
  GET_DESCRIPTOR config        255
  GET_DESCRIPTOR string 0xee    18
  GET_DESCRIPTOR string 0      255
  GET_DESCRIPTOR string 2      255
  GET_DESCRIPTOR qualifier      10
  GET_DESCRIPTOR device         18
  GET_DESCRIPTOR config          9
  GET_DESCRIPTOR config         48
  GET_STATUS                     2
  SET_CONFIGURATION

It's only one device though, so other devices or Windows versions
might do it differently.

Tomáš
