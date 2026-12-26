Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798243843;
	b=Xef/w3LjSZkzx0a5k8zeWWcjFts7v+HwgJwjdWtEo7wJFcPTl1QmC3oIRRJR8wK/oy7b
	 yFTcfBGkFXv3VVAJD3qaRMWl7Ova+3LaUmME+rIQEDun7MK7DBZRes7KjcTHMPU4Aetli
	 e+30TnnYeSsIm4wPtGQOUkAI90GcKvq5Dz2xSz3wDg80XH22+IWIUv4M4vEYJ9wD8xh/c
	 70fNBNMHedL8LciZMqMB+mKSpkk0ErVwVOrJShHY47T9jD7cLaYVyw3BFqOjkXrkfdoOy
	 La5fJa9z5CH6XbNLl+VqIEBIP950wVmoLO88JoGqx7gO5c/r7atGfVAQKVByHL/Bl7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mC1XET9A3xWSe6WXhqxjzROffpxqb8KqA+qANT6GTB4=;
	b=bPmlnHtUijTFEeN3Ywu3XNNvAHIxOWJjvg1mM0WsI3uOKBA/FnxoLqzfcZHz9bBk6WEX
	 1Y8J169s85SQKVYWQNikm0ddaR11a9vepirUoFpB7urHRyZAi357J+GYulkGBkW9+Zndw
	 nE+NzQYmlrQs04Q4pQsObQ5wLYsyYKDxmW7Q9V16kLHGkFf67mPs5L1Ubh50Cv3W3FeeQ
	 NI8oVKw3G1mYgpAQr/Yeue37ypblmcUkziEN/XPvZw4q2haE963JboqRp2duYjnom/oRl
	 ctUgbLHo3Gm56KnpvOEZu0NA2kMcTGyKdlZBKFv+LNv8WaNPPDriiNHndY3mtgExjZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp1w1B8I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A97F606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 00:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A97F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fp1w1B8I
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5601f4d41eeso41804271cf.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 16:10:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798243842; cv=none;
        d=google.com; s=arc-20260327;
        b=YEIjnkT8kR/gvgWSuSC4AhYA5KPfVHaM7HGMtvza0ffuvxaQBcSF76FOf4mNyu1A8s
         sIBZ9e+NeigSIgOZj7B5vd8AzOh9h+1qiMNAvYtg32h6VDocmjmj+o1jf2QuoPowGBs/
         P0eLRhdG9XPD/spbfb+LU3h1IKJGFZQ7ndq5wjR15L4e782ce0jNaxwREp6GKCQhqPQ4
         4DEmFH1fhZlZlqgaHzpZk6KjacX70TM9NvZo1KZSgNjFav9lNUK4bqcSESZ6M1SjpWFV
         4pLMyfJa9mAP2mYAUrjtcgRk5/SXhs8PR1sPfGbINJZNebwFVabu4YvdNhW8KBgOaW6F
         PL9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mC1XET9A3xWSe6WXhqxjzROffpxqb8KqA+qANT6GTB4=;
        fh=AcfeOQDoewbdfvqDRPHUnvGNxlMTAC70hDcv3JyGA2E=;
        b=gknWTSxuPtw5P5VsvEtgOLaPUj6xfIgDhHcc2qR2nlDqoUOpcS+gwpmjI4QzBPLQyG
         TBT1daTV55JLR2ZC9ubri3XEo+9XZLw+HSIPnTz93dZ9VN4eqj6Tldg/JcEAWr9Z5HCm
         Cr2m4IyjPqq2zrxWL3DGh3ADLCGT8VLQp8H0tWl+of7NEOfhNJgwPu+lmPuYR9xkSSMM
         Qg9jiSnAO8ZnPtdWuIPq5nYrN7tHpI3+Agpm2t/A2lkc96cswlaV4T+jgQnmmn/JRO5D
         O2hu66nVRGWJTIilBQ2xxF/NQ6tQAg13/cgyd/Q4PDznmVIFIy8muoU/SDteP7SfBnu8
         pDhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243842; x=1798848642; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC1XET9A3xWSe6WXhqxjzROffpxqb8KqA+qANT6GTB4=;
        b=fp1w1B8ITwgPN3E/CsYpS32MPaAFKrvqHbKffnlYdRwbbYEUsmktdhZLfZXnRv6NTD
         onvJIXgxMKWElDGHIoy8fKfWjbH5VsP0+PBE4iycXHizATvaP0lZfHGLqZGtQijEYMdP
         XyyqVTUXD3WC0bfJw0T4yfOCQJjGuiXGwFaTcJU2iTGLStPPfw4WXp3SEAOhj0gIFpXw
         5XFQFCKAKrHnWEJBM13Z+lxtjGBcexE8yCpivW2+/TZm8/XiYZlEBzzWhbh3bArWX0AZ
         uOJjU8c1YWb7mufmRVtb7F/kgg+gUT+TbQjgix5xMusddpKcPLUwXGo+qPToiPIjchCj
         XfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243842; x=1798848642;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mC1XET9A3xWSe6WXhqxjzROffpxqb8KqA+qANT6GTB4=;
        b=HoXHYsHJpkt0qmzTbnX1FvgjhKyFl/H4TJ8WgpXoaUwHXvdKMJ4l3yqr0GLza2gbkX
         sF3vT2MspJtHk/XoyUBR254Rqlb4DzUeb09YnsmQyUVtoGnzpqOm93E+6h8tu07o6Rc9
         ZhXc9NSM68z/tV6M5nq4lKsbCFGAAQXkrNbF+w743vVQoOlIVETnjrmGFO77gSWwe5lC
         jR1O4GVAoYJmc9xC4g3d2C+/6XTf2TK542ONBOK9Xqg5kyyB9ioXHS4cnP4/rpuTrPYg
         QYQNK0iLzdkXlQGU+QXnjJjujFxg55bVWwlM75ogCQMdlgQHyU3UH1PpjE2luOU1ApPB
         q8Mw==
X-Forwarded-Encrypted: i=1; AL+hErGRhvo0Nct5cviUFZ2raE54FbzdxXbIirPygFsrzXE00pG2svGE1UwZFanX5fdEHyrifEkNTs63USo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAtg1wRKUpFWfriLxh7CQWEOy0iVmzteiWfnERcRKYrKfMctfZ
	Y6ymyVMFtmxqOnNbmx+dij+5h7E2K5R6xaH97IOlrGYhtdbyCB6ZEf4DB3D5LdaXLPiK/W7Uo5m
	llVnAOO17649Ixwc20U3BS0PGHwotkM4=
X-Gm-Gg: AZFdTZcOv93dWY7GzfQAImDaSA8JUptznHSe0xRSuJ1Uj5+TOqqXjuj03EwGBbFXNQE
	iDt07xp1VPXJwI91NxPeAcmy9gQogahEJKsf5tcTjxI/+3IIrRo7bF5fPeU3I+LtGKIRfiz31oF
	JdoE1kQzEcNfjMWvxNDQdKrgZ1WqjJlndXS3PoEbhYjcyMo7HXrPJlBj3smnQj4/qKmi3R49Og+
	xo7f5MqKdOnskkd2tDkAKUXV44C5S3AUwTxx+9B92w5qsEQWZbcwdP+9BPFEfvjduuoH5BK5Iu1
	aVkijBzz3egDAEU7H3h4dXzjoA0YCfQYmTbYuHWf7zKuMN3Gbh9888xEmNvcQVcgzmZSaCfrFsH
	LaNRRE2elBip2auOQHB8/c8z8/i0H8nhQ3EgNX1dYAVEE4on4KjMI/ut82K5MXKyAWuVrGtIX2j
	8LtdDuWpzbt/2a
X-Received: by 2002:a05:622a:4c9:b0:560:780b:d746 with SMTP id
 d75a77b69052e-5608f479084mr201335131cf.24.1798243842387; Fri, 25 Dec 2026
 16:10:42 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221104316.7654-1-j5musyaf@gmail.com> <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
 <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
 <CAExbPXgwYe60GOZkK4-X7yhOLa_P4yG3-04VzV2aRJS3aF=x6g@mail.gmail.com> <a98d0e9a-544f-4d8a-8f7f-143619be2241@rowland.harvard.edu>
In-Reply-To: <a98d0e9a-544f-4d8a-8f7f-143619be2241@rowland.harvard.edu>
From: Hafidh Musyafa <j5musyaf@gmail.com>
Date: Sat, 26 Dec 2026 07:10:30 +0700
X-Gm-Features: Aa3M54pjx_wP_ilK6wgTWovxNHrd1drV3SBaXoOOQLWzFLuC895qOtqO_pe1pxg
Message-ID: <CAExbPXjzoSbSjwm8tkJKa-_xj73kMOq9AXHRsM=yjp=7TPOmZQ@mail.gmail.com>
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net
Content-Type: text/plain; charset="UTF-8"

> I don't see anything especially suspicious in the usbmon trace.  It
> could be that the problem is related to something the computer's
> firmware does before booting into Linux.

Thanks for taking a look. That fits what I see, since the stall only
happens when the enclosure is attached at power-on. I'll keep using
the usb-storage.quirks setting locally and won't pursue a kernel
change for this.

Thanks,
Hafidh

Pada Sab, 26 Des 2026 pukul 03.48 Alan Stern
<stern@rowland.harvard.edu> menulis:
>
> On Tue, Dec 22, 2026 at 08:19:34PM +0700, Hafidh Musyafa wrote:
> > > Sure, you can go ahead and do that.  I'm not very hopeful that it will
> > > show anything useful -- but you never know.
> >
> > Thanks. I did some more testing, and the picture is a bit different
> > from what I first reported.
> >
> > The stall only happens when the enclosure is already plugged in when
> > the computer powers on. If I plug it in after the system is up, UAS
> > works fine: the partition table is read right away, and a 4 GB
> > sequential read runs at about 400 MB/s with no errors. I see the same
> > behavior on two laptops, one with an AMD xHCI controller and one with
> > an Intel xHCI controller, and also when booting a Fedora live USB, so
> > it is not tied to the drive being the boot disk. With a PNY SSD in
> > the same enclosure, booting with it attached worked without any
> > stalls.
> >
> > In the power-on case the first commands work, then a READ(10) of LBA 0
> > gets no data and no status until the 30 s abort. After the first
> > reset, a READ(10) of 8 blocks at LBA 0 returns only 512 bytes with
> > GOOD status, and the follow-up READ(10) for the remaining 7 blocks
> > stalls again. After the second reset everything works normally.
> >
> > Attached is a gzipped usbmon text trace of bus 2 from the Intel machine
> > (kernel 7.2.11). To capture the start, I booted with
> > usbcore.authorized_default=0 and authorized the device after usbmon
> > was running, so UAS binds at 8.35 s. Points of interest:
> >
> >    8.369 s  READ(10) LBA 0, 1 block: OK
> >    8.371 s  REPORT SUPPORTED OPERATION CODES (a3 0c 01 12), sent 4
> >             times: CHECK CONDITION, sense 05/20/00
> >    8.412 s  READ(10) LBA 0, 1 block: command accepted, no data or
> >             status
> >   38.51 s   abort, device reset
> >   38.672 s  READ(10) LBA 0, 8 blocks: 512 bytes, status GOOD
> >   38.673 s  READ(10) LBA 1, 7 blocks: stalls until the next reset at
> >             68.8 s
> >
> > The same four REPORT SUPPORTED OPERATION CODES commands are also sent
> > and rejected in the hot-plug case, where everything works, so they do
> > not seem to be the trigger.
>
> I don't see anything especially suspicious in the usbmon trace.  It
> could be that the problem is related to something the computer's
> firmware does before booting into Linux.
>
> Alan Stern
