Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258597;
	b=PjYHIKCdLlm0PfDsSvEEWs9VoEvp+rRz/8KCtaP0SnicrBuSzfl76utBEntTIchLumt8
	 Vim7HB51yLIS5itT/wCzBRzwoqNURceP2QRf48yRMu3pCNVXtlcwV4yJeLLMWPYRJyzAB
	 of9hZ03HE1QVleqR0nLLP218fGb4iM9tz4VUrsqIQ9EudhUDO91J3aUeb3EnNDQd5zC2E
	 ++rvHEarF0CrZB6bQa8AFCtX2m5E+oCTpQW7QN1u13nqbAs0JM0pAiyKOKVezBe+A0zrr
	 8wIyMs7FaB4O4kyAwCGDJ8MJ6Kq+6bdK6PiY00DC+nWIzIBdzWE2uaK7nqeCBf2fN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
	b=pXqq93qtjmsdozQBXnV6e+i0/PyW+XYN9xIvQHi6qJE46Cvcw1ZROQJth9PaHzoc7PHP
	 LNnT5AOkB0CDTICzizmdnWpncP9nheNxWgZ5du2JXbrQ9TQFhw7atPYjhCRiXDy6NMPVv
	 G0KnPFLm34SKh0DFPdKFfE4k6pPKU60GzZ1X4VOkoNJnVqAaB6g2hGgwHVakFIDuEj1Os
	 DMhgCh15SikwY7uKeknyqlXxj4934eudz5XavYlOhtkRcsegMd6qKmrV7FtRse65oNP4h
	 xn+B1ZldBnQov2HWm6U9MoePTsnriFs46BKYNOJwMTrc/KZw0BdttIxrotgKDsKKQJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OO+LL2x2;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D46A606A692
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D46A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=OO+LL2x2
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 79E5F3F2C5
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797258594;
	bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=OO+LL2x2WO9jMrW9KlexPBE5jE2bb483Q+VsZ0wvNVv8hlK2IitNMhIbuyl+GAqMX
	 DKQWKB/v6Pjcz3ywfcjUyYhEr56Jm5n2H1NKJrXng7NrcpgI6wf7Mds/AN7LYtYQVR
	 KrFzpV7NtL5RiqCx/2/UQQfuL9kwQOefZqqE3jlWPoDz/gn6NKlYPVNDk8z+1yhilg
	 6xNuCU5WVHN7ZfCfAB8aNwdKgdvExNYlUz27jSNk8wNIO4hUdp48H6tbuAAE4D1qXK
	 DIODnthuRaCrBcLfZUA0jsZHQsKiBcoGAROTarSDpZu9DmsRcqeotYVCygSdnS5GQE
	 YZ7XUt7bIFfiy3TWe5UmVA35yD4faMV4Crpu2QIltNhOvmOuKLXIO4e+vt0Mij3BaG
	 /vGUx6i9N+z2bKucYGCgwToKfiMDDVYJ38Kk8uRb1/cR8uGbrRwGSQDYhdDkSzQVyU
	 LzYBF92Q9//HfmDkWKkHuueGjUY2qdczhy7khbXGfZbVOLIeise72gQc7ivwXPLcjD
	 nieTcDJHYdRcsMkslNWz8j7L5pNOhRL9mZrnASlgJBlSMmw5axyw+9WmD/10zinEzV
	 LNTAEouwX6nNBhImHmR1haLWyelZNkvTfLn9xhDptzlYgXqQEWBVFQv45sMyyECuax
	 tLmlkUukcGib8P7FOuiwobD8=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1589102a91.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 06:29:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258592; x=1797863392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=944V144gSJ67+C2RdCE5/iLiyj/U/Bk8nnUSNRiWGso=;
        b=K7tA4qw8JJmMFGFgMm8PFC9dvctq2aLeCG9hHsCoIPWwrokN9ppbcLUYynN6fcYcQR
         eyQebSJlTpXqBc8cPVeM3LBEMUOgqPdEU6o9k4Isx2QdBsR370B04sm+jFx7+qafais5
         AEz/+QvUqjHuw6V3hVOvclpyLksfnQfUh33FioRbSB8m0yCRBkhI7s9KRPmJrK904x/X
         WkW2CpqToNDrxLcrbCHZ1TniyLvNl0rUxANQ5NIpIWXlUU+Qp9UAmy4xkxilHBYEj9pg
         vBD6aEAMfYawxdwE12jDaNTJ/4B3aiISjHLAuiNc9sUXfo9JnH44O3ne86TfZ4zQfpxW
         9Eeg==
X-Forwarded-Encrypted: i=1; AL+hErG6FhY/tRCYaHuj5Wcvk+c491g0eMY/OQ/0pQGcUvETFtaJTpcGZYPtLzEl6TONcKhEtcK5j73+Cdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkhLrL2xhHFdg6qkSBqoh0zRjxwOI5OCDmxWCAh83kjotEYeQ6
	02/xwtSIBkF0hNPscKhpe2NTW2I9xlOScURfXZRVzKGQXrVexZX5NmLxQrW1Qr8T0uWFAxHqNHH
	NWWDgE9XUJZnQPyw3Ls6AgOPqig3uERK+wWnt5yEtDvPnNfthI8b9iSSl2CFGN/BwP2qwTTuMib
	qetw==
X-Gm-Gg: AZFdTZcI+Y2uTyXMhdgauExwutHkE7rMJA7n2YYTosa4MNlxVRBbXPQ/vrvwelPAcZF
	G9ZC/PpeGA7VAbOTE4GUiQsBVDpIkefTQDyBrVpjprs7vzjVElZf16obP6uEGi4anpHp/mq6qWf
	AYeWMd4suuWqUtdBrCPgaJ6ZtOMyCR1dZ3FOrXJK9+Y4JGQ/jhic/w6bxshlNXbooVWTO62S3pI
	W1JIwkbfcO4ABp/N5cAeEVCVbySc+O7ItZ8LnrY2a3eCUZUqExWEv7IDkoA8n11JsfBhALbLubR
	tOJaZQ8oRUPCFu/ywlI/v3rKcuB6SExnlNXaBl68Q/cm1pWDDA3EXJXc78FonvYHITb/x53IB3X
	Rm6xheTexUgJJN8Pd/iI4+DU3Vipf7926Oc5velV8DGvaMGmrsvn4C2Cx+1yGi6k2ZwHEj/p65x
	ZlKuY6GM1Dd+KKYqGs7g==
X-Received: by 2002:a17:90b:2d82:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b8ea036576mr4666182a91.57.1797258592295;
        Mon, 14 Dec 2026 06:29:52 -0800 (PST)
X-Received: by 2002:a17:90b:2d82:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b8ea036576mr4666154a91.57.1797258591787;
        Mon, 14 Dec 2026 06:29:51 -0800 (PST)
Received: from acelan-Precision-5480 ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm8956902a91.2.2026.12.14.06.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:51 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:37 +0800
From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] usb: typec: ucsi: recover from silent PPM completion
 in sync_control
Message-ID: <ax_5QXiBlgtmBkWG@acelan-Precision-5480>
References: <20261209035017.382050-1-acelan@gmail.com>
 <ax_1QtHzb20YtdPE@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax_1QtHzb20YtdPE@black.igk.intel.com>

On Mon, Dec 14, 2026 at 02:55:14PM +0100, Heikki Krogerus wrote:
> On Wed, Dec 09, 2026 at 11:50:17AM +0800, Chia-Lin Kao (AceLan) wrote:
> > From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> >
> > Some firmware completes UCSI commands and sets COMMAND_COMPLETE (or
> > ACK_COMPLETE for ACK_CC_CI) in CCI but never fires the ACPI notify that
> > would wake ucsi_sync_control_common().  The driver then times out after
> > 5 seconds and returns -ETIMEDOUT, even though the EC finished the command
> > successfully.
>
> I think you need to fix the sashiko finding in any case, so can you
> mention here on which system you see this happening.
I'll check what sashiko found later, thanks.

I mainly works on Dell's platform and this issue has been observed on
many different Dell platforms. And we also inform Intel about this,
but it seems there is no progress from the firmware side.

We have EC team to check what happens, and from their log, EC already
sent out the completion event, but OS didn't receive it.
I'm not sure if OS may have the chance to miss one, but re-check it
manually after timeout, we found the complete flag has been set.

I can't recall if HP is affected, we have merged this patch in our
kernel, so I didn't see this issue for a long time. But you can
search "linux PPM init failed timeout" and found some reports on
different platforms.
>
> Thanks,
>
> > Fix this by polling CCI once via poll_cci() on timeout.  If the relevant
> > completion bit is already set, the EC finished silently; fall through to
> > out_clear_bit so the normal read_cci()/read_message_in() path retrieves
> > the data and ucsi_run_command() issues ACK_CC_CI as usual.  Only return
> > -ETIMEDOUT when the EC has genuinely not completed the command.
> >
> > Guard the poll_cci() call with a NULL check: if a backend does not
> > provide the op, skip the poll and keep reporting -ETIMEDOUT rather than
> > dereferencing a NULL function pointer.
> >
> > Fixes: 584e8df58942 ("usb: typec: ucsi: extract common code for command handling")
> > Cc: <stable@vger.kernel.org> # 6.14+
> > Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> >
> > ---
> > v3 -> v4:
> > - rebased onto usb-next (applies cleanly, no functional changes)
> > v2 -> v3:
> > - rebase and resolve conflicts against v7.2
> > - Invert the post-timeout completion check so the empty "silent
> >   completion" branch falls straight through to out_clear_bit instead
> >   of being an empty if {} with the real logic in the else, as pointed
> >   out in Greg's review.
> > v1 -> v2:
> > - Add Cc: <stable@vger.kernel.org> # 6.14+ as flagged by Greg's patch bot:
> >   the Fixes: tag targets a commit already in released kernels, so the fix
> >   must be nominated for stable.  Scoped to 6.14+ because poll_cci only
> >   exists from that release (absent in 6.11-6.13).
> > - Guard the poll_cci() call with a NULL check to avoid dereferencing a
> >   NULL function pointer when a backend does not provide the op.
> > ---
> >  drivers/usb/typec/ucsi/ucsi.c | 24 ++++++++++++++++++++++--
> >  1 file changed, 22 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> > index 78c3d8105522..cf5d3d2fd17a 100644
> > --- a/drivers/usb/typec/ucsi/ucsi.c
> > +++ b/drivers/usb/typec/ucsi/ucsi.c
> > @@ -92,8 +92,28 @@ int ucsi_sync_control_common(struct ucsi *ucsi, u64 command, u32 *cci,
> >  		goto out_clear_bit;
> >
> >  	if (!wait_for_completion_timeout(&ucsi->complete,
> > -					 msecs_to_jiffies(UCSI_TIMEOUT_MS)))
> > -		ret = -ETIMEDOUT;
> > +					 msecs_to_jiffies(UCSI_TIMEOUT_MS))) {
> > +		u32 polled_cci = 0;
> > +
> > +		/*
> > +		 * Notification from EC did not arrive.  Poll once to check
> > +		 * whether the PPM actually finished without firing a notify.
> > +		 * If poll_cci() is missing or fails, polled_cci stays 0 and we
> > +		 * correctly report -ETIMEDOUT below.
> > +		 */
> > +		if (ucsi->ops->poll_cci)
> > +			ucsi->ops->poll_cci(ucsi, &polled_cci);
> > +
> > +		/*
> > +		 * If the relevant completion bit is not set, the EC has not
> > +		 * completed the command; report the timeout.  Otherwise fall
> > +		 * through to out_clear_bit, which reads CCI+data normally,
> > +		 * and ucsi_run_command() will issue ACK_CC_CI as usual.
> > +		 */
> > +		if (!((ack && (polled_cci & UCSI_CCI_ACK_COMPLETE)) ||
> > +		      (!ack && (polled_cci & UCSI_CCI_COMMAND_COMPLETE))))
> > +			ret = -ETIMEDOUT;
> > +	}
> >
> >  out_clear_bit:
> >  	if (ack)
> > --
> > 2.53.0
> >
>
> --
> heikki
