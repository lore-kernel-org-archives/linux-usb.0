Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697256;
	b=IujsOzAB2TlCAl0dU5sVa0qOWJePVDYd32/ftKlbw80AZUNT+/3sJg8vYxgrdlBDJDaH
	 Oyqe+vvteSaX17CvAKVLx4uZJS4Q8OlhCafJJ8t0uheNULU0jXYxk9ImztW5AYX1Dn7o+
	 IOYt8ibZwq0hH40ve1y9peI25iYCoML8R1GeAKoT1e5pgDWmR5YNuN6rPb6/c7PXD5CzT
	 K7VMANcVBGy89yOAfIetR6NgIWON/TXOdHot/NWVHDoIkPKx7ZimexWWmqMPDlgXpRnDs
	 Jv7UJYu5t6XJYOlbu4xiWZ4C8AUSIUDjt8VM+dlxjrvbn62TAgNIEcXip9iBOox1Cmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
	b=p2TNaCagFzTIGDdzRHNOI+67g++c3EPlVnMkQTU7noady6dX7ExhcfwR1lP76RQQksUK
	 7t4BLAWyAJKNOKfeMNkiB8aLh1LqLZsQ5UvuYC5rIx6tyE8HscnRTPCzku0gN+WjUl73A
	 /ADI/TOmjfaqyUvbIqtPjKwJdk7Ue4i20PaKlYGQgCdoilBq4JoDEqaTn1rSA6W9R6jEf
	 fZjp1maYLyK4IGvlMdb5UlJiIo28KYJ0/j2yam19duiiOL8+jB6E9yU+QKJXpyOU8t0yX
	 yzj2tIplJDpvLgt7R5daBmtiJzYcmbneZB/sSkfs7WXmkaYphIneQboA0phLW7+ncWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dTj0tvUq;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FA0606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 16:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FA0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=dTj0tvUq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566cf8359cso453494266b.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797697254; x=1798302054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=dTj0tvUqqmZLMxrSFpRV5iXO4jbPm6hhyucHg5KsMyfj4ylXE4TO0BN3uPs03batTv
         pDkHxrmib/XhQi9wH0xfGlW/qsOk85WBY4cl8V32dY3VH2vN9LYCkv7gSTXFHLE1CN2B
         DP3lhgJXmiJQxgxFz0oZtYIqpFoLKIcFZsakw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697254; x=1798302054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=LWVMmQHx6p7vL2UjGt6YuH+nisJ4ugtQZHgsU9chDfSorTy0fQ2FDMVR3RWq3Px9ao
         IMcFSfSKXmD6cD+G2FdMUFDZAFCB2Qb3h7WtGHwKfW7poP5VCyxufJnoeW+7e2STRypg
         tBUe5rckMkIchlcdmFB9YtzU5ELrOJd40Dg9vkTyPIu9b5o4vat/DdVyg2Gn65ADkdBz
         HONDUpCle2cj+sUmos1Eq/X1XZyWOTcfirTUYkNujTAwbYsA/KbLFpsl2KuOdaAys3Mp
         B8jRAaszMR3G2M1x4kmjYVZ9iGu916PxBJFOiDExiwYt9q7FdXTOQqlxrG/2Tv0xEvLl
         OOpg==
X-Forwarded-Encrypted: i=1; AL+hErFVB04m9Eeuhn8DY7qhKBABDGv/qF6Kcf8IE0J+hGEGsM93AsjLD+dm/a+zwVzk75ml8dnimYhS9Hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKFkTNJYIYOSoAEKyKp6MP+oxz3Sh3uksYtMQLNZNbJowFxc34
	CDXN7KSe0Ri29hq5ZzQA7FASaTZ7ISSG2s+zPx6wLps5jXP7mTmyGiENzvfq1hWbVtwap8HbXo4
	6AiQBad6yDQ==
X-Gm-Gg: AZFdTZdtQg/EA7KXI7Bj/I/5ztgE8onBISkQfoNs2BH2nSPcnHM+lz6Cc3RA9+gz9d6
	nnaI01tPXW2qpXsRMg49QhbHDd9DLnsHJ0KTR9acFjGYDnvotUjT63ARU8AnLzNbAZn32/IWsaH
	8TFtNQ4Z/7yTLxh2ZoEmdddOR6Z2VPvAbvKKq/iWXp4exQKBXjs2ShusAiiz3LEhSLvsKjGYtI/
	sPWBEf0XGdIzhjNM/PjXodwFePI61Pn+eGPvrrBjJVwZfrN9FT4OQpq3kd5wfK2Slq/6zpswsJN
	iLu7Glpi7cHNeBbxv8NFkAENNZMqYoRKLkIMS4HRaCIhUDIMcL1WI2bocbHoc8LaBJMY7ehpz98
	3oC7GmkS1tBd2d2tI00KWqGA0w47QpJAjqIqoMFmRgFQZK1ZUrpNWW1mHYpmDfrWlsOp1Qvkedu
	G/3Wkg1bSZJ/PUUhTlPx0yFrqFvbM+Y17EuOYr1ZuS58hRKunJnMbauMTzKelf633ubkAa7PNfA
	RjMeyHHpTobdtktpusG9A+GyWuY165nyAE0f/eI3iA7JNrbhTFRD3v4PXpJVZW5KGeQEOTR3Sw6
	n9CGFQLPWyqGEZ12ZDSd4Sr7CTQS0Kus2EhUWvJAPXGF4f4E6ACDmaXPD/NCtiueOY2EinSFW9T
	eXx95jU8HutUmqU+J05iaTYZy
X-Received: by 2002:a17:907:da3:b0:c56:710c:8d3e with SMTP id a640c23a62f3a-c599c702248mr107518766b.30.1797697254043;
        Sat, 19 Dec 2026 08:20:54 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm49486866b.52.2026.12.19.08.20.53
        for <linux-usb@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 08:20:53 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so3418498a12.3
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:20:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbg905Pb6wvRTsE6AgQzdJeLCOfU0EfYa6sDIcof3bbCRwawqCP7Vl6ESAD1Tb5Mf+CHJAhhE+xsk=@vger.kernel.org
X-Received: by 2002:a05:6402:3647:b0:6c9:ad16:72ee with SMTP id
 4fb4d7f45d1cf-6ce6439ce73mr865532a12.35.1797697253298; Sat, 19 Dec 2026
 08:20:53 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh> <2026121915-grant-food-0328@gregkh>
In-Reply-To: <2026121915-grant-food-0328@gregkh>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 19 Dec 2026 08:20:36 -0800
X-Gmail-Original-Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
X-Gm-Features: Aa3M54pfbApsuM2enrWMP8avIC4BUSdpmKmGRtyMHzpHAXCGvSl64sErYQfmx5I
Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linux kernel regressions list <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>, 
	linux-usb@vger.kernel.org, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Philipp Plocke <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, 
	Mario Limonciello <mario.limonciello@amd.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 00:16, Greg KH <gregkh@linuxfoundation.org> wrote:
>
> Linus, can you take this directly for 7.4-final, it fixes a reported
> regression

Done. Thanks,

                 Linus
