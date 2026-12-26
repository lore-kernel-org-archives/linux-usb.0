Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301088;
	b=Y7KxkcuKY8JCUIqH6ei/4vYn4EIoRk19rN4qc5EMzqLwTY01/DhMr6fHBMwO4U8SQn99
	 DVXV6ERE2QYTSnezSeTinSiv1bEAyU1SirHSYlIjXsogJTkByWA3eSyGEkoBDpgZSR8KT
	 wQHQZMV/XlquO5/BXhXJKgrMM+S7Wpk+HI3lt0q9EAZ2C9lSwWs2PYRA+b8kUx1/61i2S
	 pmcnyyJx+LbNzZIrfi3L7TpSYsyghtN0FaWJKPd5OxQYWPDq8E8/6+Ok8+RYvU2qTQKMh
	 SAlO8McJ9rt3yleomqMrdfjmV6m96Py8VoxPETUXD0aykAOQs8Ud0ufB8JeA2WALZdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
	b=bPqn2Mr1cXqd9FSbx9ioTTBw+Yh3MusyT9srk15MdiDKbWb350OeJX3uCCxTBCpAkBpF
	 fDuW2BW8Ptn9AGBsxO19VmL/57OXuwihD8dqoylzLjMKiRh7pmFaV/AwuAFKQMrPDqL97
	 WJdR+E0uIpjFPJ/9PYItShUd976PvUEddua2pYmB51ypYenUh5wsxU/kzeSpnNdqreeVb
	 VmqV2uXVXqb2u+y4zCl7ZUJpBmRdMiTd78bSC5Pzgr93ML9jJ55kUemeAlPrAddnIhYZZ
	 yFHnMmj5Fz2n42Q78jOpjDjKNmeiqN62wN4p5cDR3OnYmGBqtWxdZQzwvdU8mT3a1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469C9606A320
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 16:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so5334101a12.1
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301086; x=1798905886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=C12RJ8wuN6B/9MOgB5gDt5WB+E5mnUK6CCY6+SPjBGqbSKDxK/HRPJ1JQr3btSAYiV
         1fxIwtUNf42DjbHREvPdfoywHMiJh5AZ0ywqIoRSfNHl16byecDNb+dnQ0hXs3+1Xo2U
         br4OkbU9mLqIvd7rhARbfLIfwLlzT82gPQ7IHczSNmycyq3zGUdgdzKVihHRpGy4pzUN
         a0S0733D5G+/EDIfF3c3gwkq5xZxdm2HvgMgatRflLFqmOtfOhQd2EQ5s1ZKPi62VtiI
         IPcGeiwQPhEGwndVy9/zCKr5Diy4J07x6zWaRwiab/3+5wtLEAgEUm28i3h+oORgQ3Aw
         KXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301086; x=1798905886;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=us7+i7SIk7adxPCsAppXH+lv4MNbMRZfUJfi6au8jXp+xQAcNRFVQ0roZZGU77HYjv
         P8Kw782ab16QFJzv+YUjr5Mp9zm0sEofU51y4Iy2xQiN7DuYnRrEJgESbEs1AwhhnvDM
         p8kkP+8jyQ1P2oCnAb6meXiSgv2/JtqrMroWpQBytxEDJPDet3AOEWFgJGDRKmu9fiyC
         J2b6ojZ2WJVsjoIUovrGqj7fPpnOZXmyxf3KbtYB91FSLjYKN9tNeeUzJM0D1JW3NfRw
         lfBJsNRf4Xlddy+irXjZGHyfW8WaeU41jgm4cXpfDdx0YZikyI+omOEhmPwpsdy9LRrt
         BnGg==
X-Forwarded-Encrypted: i=1; AL+hErENMjCPLalovQtpH19CjMHjqkQX9cAQRCO1WaF2a9A+cm4dEHnYePuL2c4FpdvdL0THPXmj8eKW2Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMlWc4o3EdJuqVVRtbeyuioxelqDqJ26bWzBmmmKI8fodCW3ny
	qjMqu3g0cBwyyyBG0nmAMOY/HTKppivnxNZTS4nHBrkUQjo+vA6srUQI
X-Gm-Gg: AZFdTZdzXZPrMa6sl4nJEiOfTxObfIKFJtCW0BWiAnx/JgVl/kLNYiQa9FLDHw3uF0/
	mjKkcV7MYesOAitLCv5xDRUXV/rcoEIatwRKg51KPMf2WeOLw4rIzSoNfuBC6bIx2awCGMLRSeM
	jNy40PVP4I6yydEDmdN629BEOxk36f0lncJB/shDGenF/sL3MQg0f83WP1+spGazKYmMyYrC9XF
	h2CnfzBHYsOCqzaRX41fT4vo0cPKeUuhDSRQe50DgpqNlYt5qUHuYbGB5NsdLh9bCURYYfRtoqD
	ujAAY3PSDIIu8GUUHoKF89SN2bzcgV7wRi3CtPEEu9SV97Ueih51HiHhxaDazBdyaHjeWWtYWqX
	jcfqUHUup4qRgEttHgYOkcHpC3BEgteyssBMIgbidiPggyK/abWyMBUtaDU7kpzAiEI4NDVkP4Z
	D+EUBTQO9GNFnQrKair0R4HM02PQEANyNeNlUsAO1YPHndrr3PQWTCSa4b316DfAZLV4Nml8Hsz
	DUnzRbt+8bn3mO65F4geyrB3+tTQaLGn4HnXL/WOxwIItWt49/4U0btXfbeFO20YrWIw3vK/VH4
	J1r30J/ruSJ9UTFFnDeDYB+cKuYi0JeCWvhDRQHJP7aTvf9piu6tdKWMJ5d+XXNu2XFGFnN8G5Z
	SBRAjZ1g0gLh8ZsZxL5kaRT2kx8X5wiKwawXNvxaJbiSHN5Xlz7ywvoGk+sd3j51ZMBBsOzSzMR
	xhRIHgYhHqzRuELG/QmrtBHGBlYDqXByky8n9rZ57jk45SPDigbAUbrtmez/ll10t7hvWWzwsgX
	8w=
X-Received: by 2002:aa7:cd6f:0:b0:6cf:c421:42a with SMTP id 4fb4d7f45d1cf-6d26403f242mr6752224a12.5.1798301086265;
        Sat, 26 Dec 2026 08:04:46 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm5499008a12.5.2026.12.26.08.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:45 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Sat, 26 Dec 2026 17:04:41 +0100
Message-ID: <20261226160443.3376818-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com> <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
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

> By the way, do you know why the slow lookup path of filp_open() calls
> mnt_want_write()?  It can't be specifically because of the O_RDWR
> setting, since file_open_root() doesn't call mnt_want_write() even
> though it gets the same O_RDWR flag.
>
> And if you don't know the answer, can you suggest someone else to ask?

From what I understand, O_RDWR does trigger mnt_want_write(), but only
after the open path enters lookup_open().

filp_open() has to look up the last part of the path. If that lookup
uses the slow path, it enters lookup_open(), which calls
mnt_want_write() before checking whether the filesystem's
->atomic_open() will be used.

In this patch, kern_path() resolves the full path first.
file_open_root() is then called with that path and an empty name. There
is no last part left to look up, so lookup_open() and its
mnt_want_write() call are skipped.

It seems to me that the temporary writer is needed for creating or
truncating a file, or for ->atomic_open(). For a plain O_RDWR lookup on
a filesystem without ->atomic_open(), this may be more locking than
needed.

I am still quite new to contributing to the Linux kernel upstream, so I
am not sure who would be the best person to ask. Al Viro authored commit
64894cf84327 ("simplify lookup_open()/atomic_open() - do the temporary
mnt_want_write() early"), which moved this call earlier in the slow
lookup path. He may be the right person to ask.
