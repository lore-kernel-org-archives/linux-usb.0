Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510085;
	b=k2v4iCtRoRyXHXVVochcuFccdZChZBcdMM3aX/rVh6q3xlJslq/aEcr1kX6uDJ2Fz1ce
	 9CItLXZ6tiZsdaxYr1UF5qIM0mIPsMRCIX3NOWuNoGfdNf0TBvKK5l6PwcmMB1+gKfzhL
	 kg9Mo7xi5gPtNUq1KwugnK3BxkOGi4k7UWLv6lK28JopiA2t6MN9LkoVTV0/oeQbpOlXi
	 AFvvBG13wYcvX1vJ4L2YuYluR9xf8fMoF/WNO7XTqLXOykDkfinE8U+e1FEppn3Z7eqtF
	 Bayt/V6FKkdGk37otVomNXGnO6jCNNS18ljRtDGpkOvX+prFZ5nI9uvwsdaksF7KHoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510085;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=3nkvT2spwW2Z5s4FDKhD1G5bSlwCJ0mV1bjUsa2baGQ=;
	b=pfhTIXGqVZbTzE73blSHhn31v9HZb8M2W3Uc0DIQGk231c7gZkaBm5szgsh8kME8KhMI
	 Pgk6F5/pxNyItSwT+IWKGBt7ul8FUvOGyHgxVsNO6XTPiKhU8pK37khs298EIACEpoEeF
	 JN7hOGQ9OimzIMT+9hlkuma5e5GywqiGTkd4NCKGUFkMCpWdXSEdkCUfNokm4oNqmK8fd
	 Uq/yd1PvkyVmuOz0TejNLQF3n8pvcA2xttkSFD4L/AI0GkIipkdn/PlARS/k0vC/wOSUs
	 Ob0BTWkmeOl3aPXCWSmG1ED2+oCY4ojmrCzU2r/VVnx4QgpyQfpoD01DkHnzAJGfcFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yasunobu.dev;
	spf=pass smtp.mailfrom=yasunobu.dev;
	dkim=pass header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=h6Tzk7VX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBA5606A68B
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 12:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBA5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yasunobu.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yasunobu.dev header.i=@yasunobu.dev header.a=rsa-sha256 header.s=dkim header.b=h6Tzk7VX
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797510083;
	cv=none; b=taoUjMVlx8w+d/emX4lxUxg1cbErsyRKLcTnDTvd0mY+RTTiSnQTzDlbbORF7w6ZRlVXVaK/h7CzZXOVDHssfR0C4Fq0AVU8UITsqbbWKlmktWTMgWgmHlJWAr30AbTGVog0Lo35SeXC9Xbrv8DV2CADXps34urbpgRlLFsOgdZewaxjA5BiCEQ5SLD3zcwYle4DSoXVFQ2ZswWXByYI3hfdq0XECgqZ3uGKb0S6qMWw9ijDyUxU+DzxXeVaELQ8gkQhqhEECDuSVsSu9bd1Pfovh6LOvjbQcUKsDkHjMjy+VNiKCKcb6aaaKiQqQCV6mP6bAx3+6xnCGHYqAgKsZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797510083; c=relaxed/simple;
	bh=3nkvT2spwW2Z5s4FDKhD1G5bSlwCJ0mV1bjUsa2baGQ=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=Ohm+95aj/BdmOGxk0hn9dfSXAgwzpvNw35GC87oPUOkrT1psolWgJECBZvVi3/faQS0vj8ghWAGaTzklvXwQ/LJPbiYKajRAfu34hZ1nUbz319PWm+CAeAYQMRzUz+yxzz390ERKxUvAAdN2eYUSO+mrorbCG18WVidldg2JjaQrDJIuMq7ZXWDrd6hqwAM+AGQtlAIEK+HFNnbAAit1LFqJ5ZaVPA3mhbWsaV7thz6dFJeWd+cn/WOuadZXEqtCZZ7gPXheGLRny4npBMcAOYf3MA/CMAzc6Ghn69agUTkQl6VWc0wRaMD4bRHUrddAgwApeYOp6jEXcGkP3Pf+UQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yasunobu.dev;
	s=dkim; t=1797510082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3nkvT2spwW2Z5s4FDKhD1G5bSlwCJ0mV1bjUsa2baGQ=;
	b=h6Tzk7VXSatBk6pHohETEt8Zs2+pyXZyCnbIlxeNMJyzzqBtlvO41i2ecZGsPRrmRgt9Uc
	MmEepDfAqVV88YU4hxhtqUPFGI23DNKqmWEantfrJT0Fo4UNPFOJ7qWWiHow0hgMIKOxqU
	3CrX5BcqBgf+R7dAeBlLZG6NmZrfjBA=
Date: Thu, 17 Dec 2026 12:21:15 +0000
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS ASM2142
In-Reply-To: <20261217123651.4e17f168.michal.pecio@gmail.com>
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
From: hi@yasunobu.dev
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Ricardo Ribalda <ribalda@chromium.org>,linux-media@vger.kernel.org,Laurent
 Pinchart <laurent.pinchart@ideasonboard.com>,Hans de Goede
 <hansg@kernel.org>,Mauro Carvalho Chehab <mchehab@kernel.org>,Mathias Nyman
 <mathias.nyman@intel.com>,linux-usb@vger.kernel.org
Message-ID: <179751008263.7.15277554674109182992.1869300770@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
 <CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
 <20261119141956.2f320b1e.michal.pecio@gmail.com>
 <8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
 <20261122235325.3526f7bb.michal.pecio@gmail.com>
 <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
 <20261217105429.0507d8b1.michal.pecio@gmail.com>
 <179750643983.7.12888382025470596695.1869163977@yasunobu.dev>
 <20261217123651.4e17f168.michal.pecio@gmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1869300771
X-SimpleLogin-Want-Signing: yes

Hi Michal,

With Event Data on Linux 7.3.5, stopping 1080p30 YUYV at alt 11 also hung t=
he controller and produced the same type 15 event as the split test.

No reboot was needed.
Unbinding and rebinding xhci-hcd in the guest recovered the controller with=
out a PCI reset.
The camera streamed after a second rebind.

Without a TRB patch, alts 1 through 6 stream and alts 7 through 11 deliver =
no frames.
Either RFC patch makes all 11 alts stream.
The stop hang has occurred at alts 8, 9, and 11, but not at alts 1 through =
6.
Alts 7 and 10 remain inconclusive.

Regards,
Yasunobu

