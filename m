Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116391;
	b=dMEeAGxXValbAnmdBNEIxHJeWLv0lVr45eM+Y1a6HL2BoeMe9U3XRnEI+xqZNzDlTHi8
	 q4x/KA+Lc/EFjl0PmE9zy5av5YDApHUNXDBIGwArpSxp2uOFUZiPuiC0pQnlWnfO0CnZW
	 0wtgF6ZMKvsY36WhN12ddCk886X7Vdw37x01vvS7i7KxJulo6EkoWINTid9w1jtlq/OLZ
	 a6LUK7BIXRDSbpzXsfSCRz3iC+PhLPAWQMzHNF8tc/WT52jldyRXcPGU1c+CMPhqjzjc4
	 V2ce9RcpNrrPtg3RpivrhmePjVVwLNJbxm2fEwwwVXbrnyaDXuCrdGPGyvgUOtUvyZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
	b=aUr9qEghtXe/CZxLxgLf73IhM3zlJnJUFBIPiB/CEuTZTFF4PmS0hH734it8OuW1d5+v
	 NQD3p4u6L6FrYF3eLDDv1C4hx5earJVIy6Vtx7hPls5Q0cTo8FQMZIS5IPKFL6ad8nNEb
	 z1wlsmjCxdgn+aXWGnyEEoKCiAQ8cP+fqGH9/wJAZHX8Xq1j9kpT3PMDv+Q1YLDwRheBF
	 IO5iZEq958PCklCkDzxurudyA6RhbHkL/cvyzO4fHXd+epN0Mcq36e2KUKb2ud0PrXX7L
	 nB1k+13KIm1iMbtx0yEEH3LJVw2i94BsY9XrJoW8VamHQqkSWmNGQnAlYDu2q0cKPzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F562606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F562606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso6690304a12.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 01:13:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116391; cv=none;
        d=google.com; s=arc-20260327;
        b=Z1RdGbxinxK1gohfcrbJ3JIOippmg6uHYDusgx+vALHaKGvIdlej6rd5EqcziMFRYr
         //blzF4yetNkfLS4LDofToeC/jCSNfj1zvpgXeCxeQInZAbCtUISFGZN0/4pjszKirN7
         2LZ3YYqAsmKcgNSfxq7z4wK8jYrDHqA7/Yo+ZAV3rusgfI3zIaKBGrpzLHSs54uQkTuL
         xL+MVsWG5BvEWfNIwhrLpRjT/f83Fqxp3j99iPHEAzFQy/Z3jWMIZE2d/nkNGvDszL5V
         DdlQ6DC7lm/Tb3w1aCieSquIirJ/+cdqjnLCrkxskFV/x/Q+TNdFW/PbMfzQlsMSYMRR
         zgVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        fh=6vphSCK2JpUozceG9VzqTxoHmc5Ru7sm0BKjNEHKO4s=;
        b=pWLQRikXNCijj70b80e1FyC69+hqOGXFVix8R5/Vmm1HeIExdMr1bDzv9M8xf2wm4g
         dhkF82CIZF9jcMt6PkErs3QSZHP7Xj33S4yBHTdXwAH6xqqJJynfXA68rVF+nq2W7WhM
         SmMi/etQ3UhSMn0ennKEnvpVoSRow7+gdlP9KXG1Ta3j7/E4IctyuoJ9U89canNy6JdE
         ad8d2B4qi/YAg506GeMVqeGKrxvNiScN6NUZsS+SanQ7+/tGJTrpNak+FeN/JfLxhIbT
         3RDWBgg7lb6hyJ2Ke9o6YjJm70lvci8iHMUkYl1RgsxA5ggvyAuy5i/vlL142yevo3KZ
         V3xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116391; x=1796721191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=LRogAXM7y4a5oQdVqpfHHI0babbOVBQTabVFP/w25at6nur78vXrvFetKFj1INA10r
         3k0L6oXvjBClD31O8RdgQR9Gp2ZE0MKoNzfnhFy2XUoqdYdTx4VOHsl4O7KzAnnjxBwo
         0WdPQcOmJsTXERy3D4/92ReczasCtRTGswgbAiYX/yeu1u0JxWZ4xyhiOfvcZeySKw0c
         fGdwHCoECEvOe1baVqKRYLJG/JSdgzQjh4F4nzwx/tQWc7Yd6H/bcYAfpc790Q6yY6se
         iCjBkZAUid7Njjgf0V7VhsbUuScZJ5TpUS0A6FLslyfrTZwpVfTXCBBXLgj6lmGBJ68t
         7xEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116391; x=1796721191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=UQkOZXO/x9jmBli4ac91/8szTTQ9d2DZHO3WMDFLQh+3Fc5KolVXWzgyEyiHc0Gwze
         MaQP5L1kBzR4H3LxoE6AsxP65LxgTecHWmwixj2KDdztzCJ0VDhrmVN7LWYnyZejy/b3
         dJdxFdRi5Jc01ayIVmIV9RgYi7AnZFcrbGX6dODEP8rwuRAakj15MEBM9BDfXQ7fO0QD
         ZPSvJ3SBWBapkCzhfM88gkH74GEo+IRCzrgS6yTUHntvGjH3WrAuzrxVgg29FUipMItX
         EqwQIpfLJL/f1s6HYHPNFvl4IJ60OIHfXeM+Pnz9knqzkNjcUvS4z8Cdv5S3FgT2+yMM
         Mq7w==
X-Forwarded-Encrypted: i=1; AL+hErGa0oKmZhheb+IqlCCUqZzy6CVtg3dG6Jymuswjtmjzsvn2n4uwV0R2+Rur+yI45Df92yfHaHGKpdE=@vger.kernel.org
X-Gm-Message-State: APuU4Z92hMVHsn/QhtMdQCvshlKxKO98yh++gPmyrno8l0v2uOhk6M2a
	gstgldkA6sw3Es9F9qIASI2s4q6jzzUBA+uQeOp/9XMBz10CCNvVVx0ktLgZ0KI8oZm3L4J02rM
	vljMGwc8V+xzZPUUcmPCi2MBYOYOgbhc=
X-Gm-Gg: AZFdTZeW8JZCptFctPU8N9h3no9JsoCCTizCWTR9ujsB5oVY4Xyom/rX1C9zSqhzziI
	KO8Ad2VGC2ynJgOMGXxTHJXZeGP+vPf60EYTa/L8tb6En+QK2+htrduqniDwYzZy1IKXgAj9X7J
	DwkJD+Gdgz+jaVKc7rPLmikLofxFG42NLNaOboljIus0Qi6KToKGQFCvLPmMC5IG+iptUNEpOp9
	Cl0r50m1kaWVgPHUGXU1kiQiN1WxxVr/5wtzafeAFRN91D3QJDI0hRXj5kzqDMymtwRk3Ku0SFV
	2Gy+CipLYRG9sZP3rk/CQvhvWEgyOx54V9DIlzpewWzSPjRnoic5RNvH+DkgN7jomQFVoW4FUF0
	SwFb5hZlYvPMLbXe2lrUyyxW3JcHLnCM=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr37601561a91.28.1796116390618; Tue, 01 Dec 2026
 01:13:10 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com> <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
 <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
In-Reply-To: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Tue, 1 Dec 2026 10:12:33 +0100
X-Gm-Features: Aa3M54qumt-EW1WNVZXqsS8nU0p-Apxq9Wq_P7lSaQh43XEktWOM_bcYVpvgeok
Message-ID: <CAE+Q+ymwXKYNUF+=Ca5wLmzuP3morC1y0scrpGY2CRgZmnuQFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright up to you. We can ignore the entire list of changes then

Manuel

-----------------------------
Naranjo, Manuel Francisco



On Tue, Dec 1, 2026 at 10:09=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:
>
> > Because I was part of the company back then and it wasn't a sales succe=
ss,
> > it was used pretty much by us and a few other people who were not reall=
y
> > Linux people.
> >
> > I'm fine with it staying in the kernel as long as it doesn't create any
> > maintenance work for you.
>
> Ok, thanks for the details. I think we can keep it for now, but it's
> good to know this in case anything changes.
>
> Johan
