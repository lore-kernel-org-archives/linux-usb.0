Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243957;
	b=trW1rcLW1AcNpD4fFI/fPKq/2Lppe4lZKNfYQu1qryA1GcPH6zu4Ia2OFRnwETd8GxoQ
	 lc8bGNdTASU5qwztpl7CBmfoCQNxFVyfzgfswjbIgnB5NMImx7MTn0rz1SLUkRodhhQdb
	 4Ss2TVyrCciDlE/hi3Jadrhbd3tJpTIgLHHC83/ALS9L9E7n0n2ucqmp7bpnes6SZzpn1
	 /UArlKlR/kCZJ0cSrBhVbwCLGI+JuZuKbqKG8OwGbjOp+98mNJ271LIwCTQn05AjFG1Zv
	 Z6+zGSwOablYJbv4MrEIQjOPImPZGhxbF7WL0PJJXfECwgm6Q5+F4dfC/AyECDMQcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
	b=r3j+LE8X6aNEtBDBmR4N1XQGFbH9wi/webc7SCj95wUCIUpF3oeAv+37JWRw6Yfm0hhk
	 CLmmc0MytAyeR+OxvWoTq2NNj8hseraAfdvyoTcvJYV9NaYXskPnb2LJL1dedKaze/vvn
	 SEt1+QrB1RoOmsivvCrMLnI8Gjo0nQgmJpgNZ5kpPyYJfSXh0JXdl6syGX3KjrP6VYnIf
	 jjiE8payNeba6/fi6J0CS8xdaa/4ZIXmDi3Cpk9SGIUkKPmMJGJqKVHtTndHZHyanwmLA
	 l9InXOT5SUmB5SQxW2FinJYkwws+Kjnm/RRYppGX9Gh4d68K5+b9ux66eB/3C9NK3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOUw9r1e;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C3D606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOUw9r1e
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2185451f8f.3
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243956; x=1797848756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
        b=IOUw9r1eCnqmf7pJ1rTQ+Cfld/lhTyEOnyFQDOnUT3yZcYz918L8qhjTeyNzInj8Jl
         zoZpBHOWUT44hopVsnM99yzhDjTZnId50IsFoHDoqaXILj1fb3i4Df4jtTeqau/pjyce
         PkuNHZ0y5BqfLDIwhw57/cS6NlGa6o4GrxvnUXHM/q77carvm4JMr5TnZ9TP3G67qEpN
         d+b+Tw+5H9IOGmdVE+dhqybuU6chVXt5rkOpx8FipJ2V0hT3lUa4DIPJnqKdW+/RK/q5
         0ccIFDlMKU2GJLXdT4UbYtwQb5BxcivD0mLfukO8OiSDzXalkRZ/bT0LyHpkySDc458p
         S4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243956; x=1797848756;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5juM8VpAzksRMy6muw3QO/UMHnjtICf5zcF5I2H4uQw=;
        b=Tb6AHUw34iT+rRkPZJ7NqZcJ9WyJgNwvWpWYvyktgyj7FVnZc0H1JJt8zdS3xC8Fum
         gjX3JAv0gRU6I4P4N8V/dZIYZdYjIDM/ZuLN1BJD2sGcFS8FfVGUwL5qbPMV9poxWaKe
         C7JOmZuimYjYuptMh755tOZ0yNh2F0HRv/U1i1AOfrej1iInqylBCJatO92CXqTM3KX2
         u8NFcjv3RYHgk2OhHavTCGh8J98aHCvbseqtClmDpqLfKX3bRh4S22fNfrgVQ8sYgM9+
         YaodNSitYRwYDcw2W0LS4xtBRuH4ffd5yiJuiyC9idFqcvSvioforNGNOjBl8d9jZlpD
         QjTQ==
X-Forwarded-Encrypted: i=1; AL+hErEOQMEXxHxQPIP5EVX+oMmVQPbZDUTjOm62JKycO+OL9r0EMJDVrYdkgRCfCi/+HQXMfclDh8vzgAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjsWKweYJStQ9/ubMh0SHCichmNf4QmWBppYldmDwYpPEssiK6
	1Z3omftolaj7SQBw1Qb93eISzbR8rg/v0j+EpFaY3SbD2atyVlkxVcaE
X-Gm-Gg: AZFdTZfgxbBHpMlz1VwxW14Dt0/c1G7hPVq209mYUdXY5wpCD++DJJOvsbXsePRjJhO
	s1aI+bclyl2zVFullBHZv4KyMNqGONoCJrwh7tbqXIZSn5dHB5XOCkU+yvf1R88LNgUsDT+Yngp
	z+w8FrzlVOV+y5xEVkB+DjgxiBqGERCdQtav3NVqktTXaCS2D0q+1cGVtO5ecE3EnQ+6qw0o0X7
	doeNJakVe8TSkfIYoEy8RUAq0vV2YqKI3BcfF06oE7OylJrZZMHqGflPaDZ3gLj8E/rTjJ6Q095
	Jga9JWwR60Qqovt5GPABqYA7Njcz9z/BpJrR8HVKA4C6YxQFAYZkBYUV9t8IA1xSUVfEt0qD+ej
	g06+ui47UZZqW8AoJyteeUzUdkk061elOc2DAdA0N4JIABjuDMqWEVgEzxTiDD1vGqoix7+K/b2
	+27Zn2clVnSzY9FAeP4b5Ll3MIMV+Cez2j/Na87GXtq88PokN5IwuAnt2DotPrgCEkIake62/UG
	Cd9mVooakZV+kxL/T7KU7VaOPamP1vnMyulzIkDEzFT0xdGYbBEg119KdD3o47mLbGmcWea1Cq4
	1c3Y0DpNEjkyjvieWJLtMYMVO6QVTNasYCcT5Vty
X-Received: by 2002:a05:6000:40e1:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4e55a7d95cfmr9435019f8f.37.1797243955663;
        Mon, 14 Dec 2026 02:25:55 -0800 (PST)
Received: from foxbook (bez183.neoplus.adsl.tpnet.pl. [83.28.37.183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9583807f8f.2.2026.12.14.02.25.54
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 14 Dec 2026 02:25:55 -0800 (PST)
Date: Mon, 14 Dec 2026 11:26:04 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Oliver Neukum <oneukum@suse.com>, Alan Stern
 <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison
 several urbs at once
Message-ID: <20261214112604.77b1d52a.michal.pecio@gmail.com>
In-Reply-To: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
	<20261211163351.63686-3-ms1qaz@gmail.com>
	<20261214105409.60cc0af2.michal.pecio@gmail.com>
	<CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 11:19:52 +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> > These checks seem redundant; usb_hcd_unlink_urb() performs them.  
> 
> usb_hcd_unlink_urb() dereferences the urb without a NULL check, and
> entries may be NULL here. The dev and ep checks are copied from
> usb_kill_urb(); I can reduce it to a NULL check.

Sorry, scrap that. I was looking at usb_unlink_urb() which performs
these checks, but usb_hcd_unlink_urb() doesn't perform any of them.
