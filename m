Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798625205;
	b=Zqsue8DIiUe3B/DCS1PhIXu/C0+CtGn6OpJqnCc+m51rkE7Tad+DWrFmjNlPC8tVarhi
	 wcFCJyxrloqf9Zmt4a4sBwdf4Fwm6k8H0J8IaF+3JaMdDVa8NGrNoS78FzjlMtKF7IFjb
	 1leRAuOta0SZJc4N9TE1yOq6PNX4nArRn3oUtwgLTXRrkf5+yiT7iGwZ23p24GWbSCzvw
	 nk6LHGuSRAPHIb+RjnG7/fjPSHzsa4VW9LOKxjjbJWpVu2Ax11lHPl349BMN9SC0X493X
	 +kqSUgxTw60HovoiKk9K5yIFqcpbf2KEYUrkbx44873q158Rt8fjBxC9yWL1oMC/HEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
	b=bs1tFNz5TSZC5DzgkXBnO7fLLwr5PbYhbqk2uxpPhuzXxWi6mMp7yPmgYHdVTMdce7b/
	 CZYsIvHbCLotgwm3P3n5U3Odco4kvBxrPkD2ffI3Tdlp94lXPGMKx7JrEQuyP/89yWn9x
	 wMLhTjinGFuC/RsJwbmjTfnXip4q0lulN3CUBNSmYJBxJfuYBg7a81hO0cB5qgUfoeHCe
	 dkOGfUjdD6gzE+emoHToJkW1X3b0/MxNGVSCz+pvaAxRQ8VhaYI4/3XU+L7Z++1E7O+04
	 1odcDo4dJv+QbzK7sc2oq68++4wYm20wUjt1RyrFI0jRHsr13kUs67SB6Wik/cpRL+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmTqMR5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650BD606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650BD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmTqMR5f
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so10637555e9.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798625204; cv=none;
        d=google.com; s=arc-20260327;
        b=fEkLe2TYRLdu1ZZzQq08R2aLpvma4EO1Q9P6Ui7DQQfkzYSDxdrOQu3HSrAU0Lu9hL
         mDENGeRKQdiVXZDTpMwAXsyM4Gxn7fbjkOKN9ZHs57+ipRsLHM5qk6Oy7nyh+F618ycX
         /xgsxZY/xFJylrzNwWby26sFji/a1Ss2J8ROalu4Te8kZi1n5ss+7iUh297rcAmgITli
         FFag3tGGxtXDOL17Re6y97+BBKJLczVAH+rn0CS9tbeY+VWvBRYD8+c1xSqHLxwUAMX5
         7VU1U/GvTZkueKhua8O+YP/BELNvVCtw8EtR/FirwUfdmBP8Q6Y9O/+97fdXRL0bdbx1
         pMiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        fh=TNJpzMgiac29EDneplsRXLrTHfiLxa1SNJO4w3iwD3w=;
        b=B0TOcAu9p1CtUm2CaLR3syBemiOyKZO1xy2hBdzF41qsC4c2D465iTszv7my2j4j38
         3DhX5OdIa7c+s8RahacAe7FRYXQCWmDjFhh/4afFS3onPEYBsG+wWRif2V3pdrD6vECn
         TBVjykWn2GvrqV0r3LxXedyxbCrBztzWLZ4ZaydlvwzK2npJRVh15pi/H/YEOycKCxZO
         yhzyVcnMrwfyMGysd3tWjFGZjJ6SBfwJ7H60p69Wygjz4sZDBqHBm4gZrblDU+QFufPO
         32k8zAWc5EkaUixqaQjAhJc97OB7jsJ8IEiuekDFcuuX3fSaihVq0mNx8v41Ueb2khdF
         Qogg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625204; x=1799230004; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        b=LmTqMR5fI6OqrDhrqqKeUUmA+Ui66Gf0eu9hyzAShplfY+lEFJWnzMg7155MOga1L9
         hd+2fictpwIyKsghGV2xzkKbVzZHtuL/Rx46ZyUudodc1JAI4H3ayKthlzaQF6HgLuoc
         Fqm8v/bSeA+dO16fLvZcR7mRQEhd1cjvbkn0WK7HyD4gvhopGM1xQaKMxHWhhVXmeFCw
         rHx+lS8G4HRmDaT8GZgWhnhVUvZbv74YzaFYbEbq5L3jYI3Nlx4+wzXxyiLwF7eCo6uI
         +jdihDxkvMuXRvXdzqnMJfzz10KTaZGETh8O0WKHioUjccQ2TS3o8Fw14uDBHhAePgIw
         O9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625204; x=1799230004;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q5chQjAXm2iU41WaLMFb/jCSsBLcmynhLjNoHCXlQC8=;
        b=UdMPZ+P+COMKNy1nulmd7bh8pPj8teCFO7Qc4A125bnMeloEaUSJS866sKRWJpQrud
         Go3iOQnEMNEF3Hs9pVztyKijCc+Mnl5FjFQ+x6yzQFAPVpvEA6pwqDzD5kM936PiiQT+
         P0WAiRdTKctSc84cT8M0Bwu7cBoJUb3Ks6oBLhVg9iGK7c9qN9UGIQkrDiFLn1jKGqqO
         ArvixDuqG6NO1HwNHhgAcQganh2o8Y6+9Hl7iEXvS75S/w8hIXAr3LG7qKORtxI5YI7I
         J2d4ySgLyE7VUA1XYk5A60kXMJyCKXN7S+Fnge1ZV56e6sQoSUWl/NbyhTTkptdpenVl
         XETg==
X-Forwarded-Encrypted: i=1; AL+hErGSlMt4Jo5mc1SmuuSEE7iGHTPh5tgOA41wWQgJRL353FNrSOkZM3Us3XcNs6qBDicdBpap6uwYys0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM0FwDghXVZPBCXepjvLx9ZS0d++B2gpjfKHY/mNPb6LAm+ZPq
	Plkrk0oN2ebDzqAEqDQ/5mdcQ88GUhBBVfPF7rBHXiHscBJXamv4QnYoSPocZptslUrd+CnqMqd
	mnE/8YhBtAusa9ppXeQBy3QY7HNlK6EM=
X-Gm-Gg: AZFdTZeo8BxKi0WXXcGj5stKlbOE8QtC9E3bscVtvEiF0OUOyBh2DW72h7E/7DxLiRd
	f2jU/k0cEpdCGFXRnSnaep5sFoC+etA4i11x/4kXKQI3OgsVZBN71SVMReyeFywap4W/WEEP5wH
	sl9K/yRePJfrGaQkOz0STTyQWCyNFIl12hMA3x9XPPGrwhVq33KvJtW4zUVtSl7y2DDUORj24oH
	A/h4gei3j4Jog1GOeTYn5//TdmjpwDTumutgFVbi2UjLavDOP3D5ZyNGgO4EKEBQrr4jEjDDhYH
	u4dHWBZyfkDZ8cYRXALN+D/OBzC08DbD/QNARws2yZ9CsiBOH1XIqUzIz0pcsryo3CjrMYtF4Hx
	NyHcIqjK9P3WWaMXAOK80aTa4ijJgqGpd0OMKXraCF8Wqel1/KFAFEjx5sq4=
X-Received: by 2002:adf:e187:0:b0:4f1:497b:82f4 with SMTP id
 ffacd0b85a97d-4f1497b8513mr36186656f8f.4.1798625203603; Wed, 30 Dec 2026
 02:06:43 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230083558.85512-1-ziyuzhang201@gmail.com> <2026123044-nag-tactics-7240@gregkh>
In-Reply-To: <2026123044-nag-tactics-7240@gregkh>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Wed, 30 Dec 2026 18:06:32 +0800
X-Gm-Features: Aa3M54qR1IWtSjN0wq0oiDfhciUFmlbs2zQa6qT-3KObqcdPtrO514AErR8h3sY
Message-ID: <CACPoYJxR=3BbU_9FQe5quXrK99N_37Xu+tTRzvjyx6wnbh4_Aw@mail.gmail.com>
Subject: Re: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Juergen Stuber <starblue@users.sourceforge.net>, legousb-devel@lists.sourceforge.net, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 17:04, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 30, 2026 at 04:35:58PM +0800, Ziyu Zhang wrote:
> > tower_read() holds dev->lock while looping until read_packet_length > 0.
> > On disconnect, poisoning the interrupt-in URB wakes the reader without
> > producing data, tower_check_for_read_packet() clears interrupt_in_done,
> > and tower_read() re-enters the wait while tower_disconnect() blocks on
> > dev->lock before setting dev->disconnected:
> >
> >   tower_read()                     tower_disconnect()
> >   ------------                     ------------------
> >   mutex_lock(&dev->lock)
> >   while (!read_packet_length)
> >     wait_event_interruptible_timeout(
> >       read_wait, interrupt_in_done)
> >                                    usb_poison_urb(interrupt_in_urb)
> >                                    mutex_lock(&dev->lock) /* blocks */
> >   interrupt_in_done = 0
> >   /* loops forever if read_timeout == 0 */
> >
> > Convert dev->disconnected to bool, set it with WRITE_ONCE() and wake
> > read/write waiters before taking dev->lock in tower_disconnect(), and
> > check READ_ONCE(dev->disconnected) across read, write, release, and
> > poll. Register wait queues via poll_wait() before checking disconnected
> > in tower_poll() to avoid missed wakeups, keeping the lock/unlock barrier
> > in tower_disconnect() to wait for ongoing file operations.
>
> Are you sure you need to change the type to bool?  And why not just use
> a real lock and not the WRITE/READ_ONCE stuff?

Hi Greg,

I changed it to bool only because READ_ONCE() and WRITE_ONCE() don't
work on bitfields.

Since disconnected is only set once, I thought I could avoid adding
another lock. We can't use dev->lock as is because tower_read() holds
it while waiting for data (and tower_poll() does not take dev->lock).

I'll rework this to use locking and keep the original bitfield in v2.

>
> And how was this found and tested?

I found this with a static analysis tool we are developing and checked
the relevant code paths manually. It was compile-tested only as I don't
have the hardware to test it on.

Thanks,
Ziyu

>
> thanks,
>
> greg k-h
