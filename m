Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988613;
	b=WDnBMxMpjqFHqxcfqqZ01yFXyyinUWfYbkRRfzTb0UwdBvQWLdOCBW+0U+MympiuSoSg
	 6oDFQs7to1w+WjeiLO4p1SMFNO5h+JWkplSrFzOP3uyd9AlVYjauJH4oir0FeC5NuV7tD
	 sNXjTLVdlrpsGuF4hSSLpu2P+HzOG+YFMu6lWt3/8i0f2G2ypWLkw/a+EX+DV23L3phAW
	 Y71C/2nLyrM7jVasFqd78av3QaR3Llpr8NYIOkA26cH3Jd+NJbB1eVuITMR7GQCYHDV1K
	 AJzMDz1OAhEwK6b5bjZL9A7yOMYKeW1MrkAGvCCQDFH6pMs0ZVGBk58rpIrlE4FkuHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
	b=M141CdBvPFgicrHZygym8EVyzlyeY5nXIDKohoYgFeRsGci9WDDH2OrHL//GseY8DUbI
	 1jEmv3I8X0bhCzwTSiIId77F7gw8zztKJdNHnYhQHTc8cMEcIFdviqYViYcuKOsfxRsA2
	 7qyOd3Guc27so2RSyMDToeg94EOIbQ/dFcA+Ep0UerOFulpVZQeR1jZ13q71yFz/KBXMk
	 XqKzPM3lJIU7EiDspAjEstlKZfaV33qxnz1GRHfts43+0tHPoSG5pFPwc60KWzoNG7Nnq
	 302cecmdzPS9seerh5NE9Q2wXT0Z8TJMQLGEWpWPXfgVqtVi97N5eZRa2Y5UmHmmVPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tg61j8p/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.132
Received: from mail-oo2-f4.google.com (mail-oo2-f4.google.com [74.125.231.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C015F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C015F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg61j8p/
Received: by mail-oo2-f4.google.com with SMTP id 006d021491bc7-70399d7f076so332781eaf.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:30:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988612; cv=none;
        d=google.com; s=arc-20260327;
        b=qqMVfsXORdQIawJCA5hkuBXgGbv3OXgUnBoXJ9dlOIcmz0P29WShJo7U9qvc5QyX/W
         ddn62hKLxa486kULg2pE67WEIqyPw9DXS3rds+p9DTNlhCJlfiCcpmF6mfslUYfBiERO
         iKmcnVdk8vtERma1Xky5t7JgM3WNBDSp6McuytTeqttaL+3y14JoWHr9tPqS6TkWszN4
         7B1x+DPRgCZCmUadRMJB0rAleZOj1TVdLeUifoI6prm6rAgGvnc1p3nS8JFIwwDEgBrC
         8wwvfjUhKwcZNsvJbXAkt8fOI7fw42GOockYVpo2NuWFVlxb1YGJGDD7QG5hBQJrmWfP
         6onw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        fh=NuWCAk0Us0N1WoKmJMurQ3BfFqlAZpblGedcw6Ld5ZQ=;
        b=Hum25c6kdscrU4PwBBtOUttgfz4TVvAlGLZXtHnsLa+SOeTh7baGDVpZa+TReC7leD
         pdyWXHKHXszEicDq1RcLZzOQJjBn0ePASjUgbLLsimaPaf9T91asm16cK01/yRWqzoFJ
         ja4AAblwHrOtY0JhNQGjUECmP1SQWs6Um0b95ukbVOlN8gz6DBkqWsr09v9+vP/YuvPF
         RiGtELyPFl+pPHpWcZRBoz5OhjGS6S22NI60PfpK968TdaKFIaeLdzR02odOiOymOEY+
         la/uNDIeOeHfGV/db3I88onpyzB20Je4/b16IztpG+sQZXPKfYfCrKLmPPnMeRr9jav8
         3t8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988612; x=1797593412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        b=Tg61j8p/IidON7D543LMglQtiH/bFuF09l8hYzc88llnQzfrbflCgkfVabzBbzigu+
         Ze3tTCT4LjYH78J5+Ce3I530IAuG0PHYYHgYLNXvyD+71VAlSYhsia/48vJxIAR7J0p8
         8552brqrmbcnnKFex/CHr0xM4OxERmvALY6hrvn5S8epGhOQzKoEq7zPFUNHBPO6FCby
         Ar2It7rwvsgOQGI1LisQLDLFdp8FraU6MiFqgtscq3003oaj2kEQ5jzDUYMoJRzjGfUI
         hXD9nmUYOYuI3xrbH+yVlQBbrBGR16hT2UDhidatnsj6dEezlbxVmfWcZPfD7pmTNpTa
         8wNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988612; x=1797593412;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DXA6mW/OOcOdSA9dBdV8jHgDyigsbEM7L/FH1TedVh0=;
        b=2gNRtfnx2iznbRkOY940E6vIcUH8iOVx9PKZrdQNamvYBsShbK7+YhscoB2D9E38KX
         QNtK+vkztqjYlzpzewdAqRDO0l4ct2hw1tTiPEuHuG0TSgXlDt6NN8Osp13boTCOG0ou
         vck7jlMZYKF8ls+zSyzdG0tFk321+jt46HsSxs+/3YhE0zT9U0yXDHBaPx5VsuqOrZC8
         RcBr6y11A+RaUvjyaI/FUbt7utFQuA0Ny0Zl4R/5fZ6V/36o/Cd+4RVN6dN69JjEcTh3
         x4XD50+BqRn3O7hVtRLLA4h5rYT3MDEwBSKY1OOgURtCRc8olNeKJuzZD/Oy0Z3VPCIm
         27AA==
X-Forwarded-Encrypted: i=1; AL+hErFonOZYCrfp3gWduI0iPrARHgv+SARUY2yArgL4hePgsM18fE5nYJIQX2yR5p22OpgB81HAgHu0C6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M5+JFHebAqg62qLKmODpY5uqNN56I38zwksI4hTmQC769Bxcf
	PGc+xhRwC4SAeTJ73a6/4JqbkB5n0pO8MTyh8sBwvY9ge7Zow0nW5UpExV4GuinThv+8ia+ay5L
	wOJWhT3mYk7xYoDncIQlCemGbMcjlQqk=
X-Gm-Gg: AZFdTZfb4zt/gvWalujRRVODRuhzVenapupZs8XwfS2GRhHnjYFyJ2dtDJCIuIiWxA9
	E+Kne3kSDN0RzSkeSBdsEZklTbF/wWgChB+lxT0t5gVSsdAaVe50q2mOlcVH+qieqiKMt1sOXW/
	PXpBXOAZ7/RoFFB+yKPcQ42N9D29jRqrNqMf3Mu+WGAv4XacYmNBev/I+jUBH/JgA5O6YmCGtXM
	lIMKHmCCUNSqbtpbHGvxNaA9VYjKvJy28IdyFA4Fh3lz+l/GVXlpZ9cgnILbsLojBOmpKfFMTmy
	VRNJduj+fOQEouqgYThTDpXQOZCHT/HNc+i7x1d1v6Oa6qrjR0Syh54nQOjM1mepFSLIyFjYj1d
	gIy10hGVzytSrsa34qmonwmwZCo64rf6YTN5+cSgANdDWEyZjLBPnEEPBwIyaYTIP8w1kvuBd20
	SR/reL02H3/afp+o2TjD7uMfw04bIDuVreKSdcOHhVCGAsvY843sEVn7pwyD576eRcAnPbmIW+f
	Q==
X-Received: by 2002:a05:6820:1388:b0:71a:e645:ddc3 with SMTP id
 006d021491bc7-71c4cf27001mr1617505eaf.34.1796988611240; Fri, 11 Dec 2026
 03:30:11 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 03:30:00 -0800
X-Gm-Features: Aa3M54rmI9IVD1KO21eUj-jTaDWcBN0XZ1LF40eUUg697xC4yDcBe8fRN_vQpKo
Message-ID: <CAGEkeHfZ7EoR2OthXHDk73Y-stduXgpwW6w_6J-xRzNh4dFCxg@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: treat UNICODE_MULTI properties as Unicode
To: piyus@iiitd.ac.in
Cc: nkapron@google.com, gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kapil@presceralabs.ai, andrzejtp2010@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 08 Dec 2026 12:53:52 +0530, Piyus Kedia <piyus@iiitd.ac.in> wrote:
> ext_prop_data_store() keeps the data_len of a Unicode extended property
> (types 1, 2 and 6) in UTF-16 bytes, twice the stored string plus a NUL,
> and ext_prop_type_store() doubles or halves data_len when the type
> changes between those and the binary types 3, 4 and 5.  Type 7,
> USB_EXT_PROP_UNICODE_MULTI, is accepted but is in neither group: after
> type 1 -> 7 the doubled length stays, and ext_prop_data_show() copies
> that many bytes from a buffer about half that size.  Writing type 3,
> 64 bytes of data, type 1 and type 7, then reading data:
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>

Thanks,
Hungyu
