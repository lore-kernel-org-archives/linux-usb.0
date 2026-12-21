Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839731;
	b=A4w2h8Jypo6QDqJFF8WV6vK1FSEEq/mNquQAjII+qLTYuLrWk8gZ0ERPSymqikapas0y
	 jTaXE+diq/XgLoHvcdmS07zUD+MtkJfHAEfwS/bFrtUs1rzMgLM6oC6frNCmEu/grlT6Q
	 REzyiK9W1gek3B19XJ+9vKZvBpYuC+w44xQG00VqFZiFtbJXTF4CjAIKS5oi6Bes4p2ne
	 bLYPiFg3kQSs5p0OVTP9CnAhjhP2GhiTZuWgltBo37BLbmtC7ck0BvZjl4OFiqgH6k3vk
	 SMA2il0jP7J9OkF7kOmQtd2xtdmSjitwTB6EJN0vzSMGQ6wgMsqEBeel1ch1VLXihRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
	b=bWKK5ILc3TSRnXeAu3ORI613/z1F909HVT8iG/dns234N3agOVX2tiwGVGHM56EBtYKI
	 qmxK1toUC7oEVbwk1R4DuLoLqICxnr3LG28mZ3jdMAiL0ihjuBsQZocTi+RpeBqxe9bw7
	 fJsgyyuMHzHqlLMgqjuwn1GczdKsxcudSQliEG3GHvQDXYcg+R6+lx2xFAcWKDoda7uR5
	 InbmhHVSd160muv4569CUrteeMGB2kmgqyK/VDR5jOdYMh/IehtqxEL/RqvPAOOPH45xM
	 xaeW+sPzwJtNDJ8omdeU18SZA5RMpQ3kCjPESc5M+KDPSDfym/cOIq0eio1RCQ5ZKpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="XR/SxHFp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62D9606A33D
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62D9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XR/SxHFp
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso1819592137.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 23:55:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839730; cv=none;
        d=google.com; s=arc-20260327;
        b=UCpBpaALh0igzKEVjGWaUOXutSAzIshyGEsDDJgH6lhEENUNpkk1jbORSsq933aFBT
         Z4SVg4qtaTrrS7M1Y74R3fxQLcIIItAWlUdq+J1NehprSvkXZcLxzW/+dVKbKBFF0Z8p
         c1pdbBfYdzxy1Sz8ApJWkSavWsICs9W0LQqfLJEyHfPtutpTa/KtSbqJlyqlupYQgX8Z
         pKP8ahAoB9NodN0OSp3kHR6ZiVgbc0MJud018xFN6JzpuXxgsGuUFAMEepW82tneYEzL
         NzMAY0cD3swuzhuglJreq/m92enjLtE2APt2nXZEGIb32j6d96CrWNXqyVvo/9Td9GBZ
         y13w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        fh=rpVshEiukfUnkmRqjeshsLLp/5mIu2R9XNVY0MThecY=;
        b=YNkrG8B76wZ69YDJK5PN3m/Rm6bbR2kTAmr05tHAwk9oe3sCo+4Kk7axYtj/0CD6Re
         /BqABEgsFV06N74YkmSmgpI7oTq3S7tqBJZQ3Tri0aCozNm2HeYxl/HSU1BC/GiraKPg
         TK4lPDBJZ1+6YHvtC8mJOFxzmsTPH3CyCtIWlU3YIm+hb0dF9pi5v132dJeg7cpuh94T
         c4O9pUXKG9EWlFvf0SuOaoDA/IYfCeomoyJp1i6tlFOUceZmYOo+Gogndsn9gxG9qw/I
         XN/mTVeUywBoFfl5SYN+uKidbkyrWW+ByPwrTohzhKONCETCLXQh+ev/6eyv9OM0CEBF
         75DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797839730; x=1798444530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        b=XR/SxHFpLQyaJMDBtlSh2k0SJnbFXU+/Wnj9NyZw/YALdANrjNcqOBFHnVK1K6coYW
         cwHcSZQ1uBE0ylLC0EVD40vo0a+04JxWOipgJFgeRA4gr+j8KodKe4P3cf6rHjFpzrqk
         va2uhRLkVCI/nmrOlDNdoM2aXAG0js9MhfOY8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839730; x=1798444530;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        b=vZD1vW8NTvU7WAAZiH4oet197aZj+xa8sdtbxI5LLPFqBf8rXskPZROX70x0tWhXrE
         k0eZybuJe5MBKc0gsQW4+eZWxqD7hJccyX4pREmpaUe2mTjHZ5/SxKchdwwBsbrZKUqE
         l3HU+bAXbOsUgDvqwoR05bPKolMDc4rD2clGznBbqX4NDAb5bHEGcns207MPPs5C0zeg
         hQptD/kt/AP36j4yr1Aqj/hab4xdUktY2+nbBl1j2QXcwG0Lu1Ci60tNHItswC6vGMQk
         vdczwAGBX8H6QB+bFHo1DDjLQsY2iKSe5y+dnkNbkjlgsPtWRstfcEtmxB2l3zbn3ZYA
         aD9w==
X-Forwarded-Encrypted: i=1; AL+hErFelEqAHfsFBod2AKe6qAc6o3ovdzojoMhftFxPZslz79s/lFTiiyC5jdI3wVQdayCBsPgCyiM73NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3rXVLZ+g3J7YvY9WZiIeKh6Xh09rn18OXnacDZkcnNno9usvc
	6FCkZDbvTgEFgan7GycaXXm2ybr7/DcWBWxkezdKPxhhU6KkJNZwn1jXFFO/5wuxBA0pTUXpfT3
	Sy9fQ+cRrm8ooIsuH7xJvVccf2s9l9aTzy8x3w3a8
X-Gm-Gg: AZFdTZfDJ8WQ7e1Lomr4w12m0aN0FqIM0JG8B5UFGAX9gIpykqwC+h/nIpIQ6d9aKC4
	3vmrR+WQOu5bDP3mPhjdzMxIKSq4CoPyCGS740eGmhlmZEGGvCZm1c2aKqbKdcWyxsd0B1BK5JS
	UkOm0trwJet+RowYn9rUKvuyOYUS15057YQCpvJSJyql+sN1GGJm2qZ1YkMIdwWxbZdwrSnQaJF
	lV+WbJpRE3kWXG1Wz15zUSGDvFds3slDm1rz/T8dxuJ66dEU91Ag33ayhcp/XDMRUq7rUKxs0v0
	ovCzmW/YPSPaRkU7mF9isLhgSUYxeLiWeGB5lzJvmm8zEmUTYUGKC4J3+k9Oy1O20vQEpUVoXyh
	kCityI2HR+N57LnDkp31Wh8ein2eAS9hU/3tdX43VJZtDBnupKD1LzCmBh2k=
X-Received: by 2002:a05:6102:6445:b0:7db:142f:23a5 with SMTP id
 ada2fe7eead31-7dd9095728amr1993311137.33.1797839729706; Sun, 20 Dec 2026
 23:55:29 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218110615.3324913-1-shivakumarmar@chromium.org>
 <2026121817-scooter-unworn-7e06@gregkh> <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
 <2026121905-arson-making-fbd2@gregkh>
In-Reply-To: <2026121905-arson-making-fbd2@gregkh>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Mon, 21 Dec 2026 13:25:18 +0530
X-Gm-Features: Aa3M54oJRUe9ZpSmjaxTSFwl-Jr-6RloPoDKRm_AyH0jD8AlMRjfQmXEddV2Fzw
Message-ID: <CAJnA-v7f6zu-3hKeFjoMAwF6rPf=5G9muS2xTZ3FfPEc3PghDg@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Please always do work against the latest kernel tree, 6.6 is VERY old
> and obsolete for any new development, you know this :)

Understood. I have now verified both fixes on usb-linus in QEMU
(using dummy_hcd + g_zero), root-hub remove returns -EINVAL without
disconnecting 1-1, and an interrupted sysfs read() with SA_RESTART
restarts cleanly instead of returning -EINTR.

thanks,
Shiva

On Sat, Dec 19, 2026 at 10:00=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Sat, Dec 19, 2026 at 07:07:50PM +0530, Shiva kumar Martalu Gachanti wr=
ote:
> > Hi Greg,
> >
> > > This change doesn't actually do anything, are you sure you tested it?
> >
> > Sorry for the noise -- v1 accidentally exported only a follow-up format=
ting
> > commit. The full diff is in v2, and I build/boot-tested it on a ChromeO=
S
> > 6.6 device.
>
> Please always do work against the latest kernel tree, 6.6 is VERY old
> and obsolete for any new development, you know this :)
>
> greg k-h
