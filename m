Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983719;
	b=Cwzwlvr6oQ+b8uw4BYkLa71FDIsDaIyO2Lt8RnrsaLKtjNMmaRT621ewLmyZ6ZTS3BrV
	 WIy0f10KsGV8zQGtSmoWp12rJML2LKkS+dVvGBFYdPSvTUavXlp1LSc02CA9yFqiwnjtH
	 3Ssfysd+CDGQOUiu48Y4IIBN2X9LZd/Illi8Y3jNDeXEt2sNznNRq3b2eXpHl7dVtocjF
	 d3770cJW8mfCSMgUs9QfQVFeVuKvcaso+So8annxPaE4x0zVGpY0Fbip55KWPLsyfaVjQ
	 WaxVB4ot04Cx50G54LTh3jQTJx/XXCFVHb5+vap8sAJF070+n/M9uW8GMrGnmntjovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rv4dLXvOqBNiq1RfYy2LSwS7SLym+RHPsJs+4tcu8DM=;
	b=aN1OABnybTvBD37lrC5yp+W2wgSYpiISTLFqL6/5zhn2PLZw2vjCoSwed0iyaAzegS/2
	 +voa5YR/MEAWXnSxqQTHv3kwto29eACSFj+m9rZtUG3oj1ibsGiENxBDmiNCuuRI9Uxom
	 S73n8ksJc4Wyv823F8XZBIMisgmw8B8Dd0RkSlIjH/zPAzcKdYzcH9dWnZfjjByQguv09
	 EyQ/bYojxGgWvXYusEbeHtERIw++j5zOY1CWpXANE4P9GzGnn2nLEJEUSt2/dD33AESeo
	 p5Ni+bwiArp8fTmkKNEVO9eD/RugknhYYETMxuE5TRDKIzefKgpA8l+pd7cLO/icehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWpKkV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE7606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWpKkV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52ED21F000D9;
	Tue, 22 Dec 2026 23:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983719;
	bh=rv4dLXvOqBNiq1RfYy2LSwS7SLym+RHPsJs+4tcu8DM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZbWpKkV3NV86h0d0nhmbjd4BmgshDElXRK+S9DeurAfAX3PHZePmfKB3o0Xf+DG2u
	 cnuVcWqS1K0RaqLMr/gpOZxTwbfRToJa5Bc47uY+gtOlrNfe/ppZ7HV0YSXEWGeO8/
	 UPXnzxIXkkBPHTLdyMZj/Phwjxm/MhjV29krRU3KqqxHhXXnxWqzGlEEVO3fLmLfG8
	 vGhIfENtIG7m5dY5MpkaMmVaGFAlywWsOMUpW1pESSSNNZSvUQHZnlhgvbP/ZXJjo8
	 kwNd/n4wQc54hEAJ8bjD2ksooT/KO8M+zSGf1G4lDu/XxVkHL1L7R2mL957BrG5RDw
	 Bbw4KrbX0zimA==
Message-ID: <sashiko-outbox-285155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] USB: usbmon: don't let a blocked text reader hang
 bus removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222234542.3626363-3-zhenwenliang@google.com>
References: <20261222234542.3626363-1-zhenwenliang@google.com>
 <20261222234542.3626363-3-zhenwenliang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:55:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: usbmon: unnecessary cancellations_mtx locks in
  mon_text_read_wait()
--

commit 3c7a5a009111df2c62b4d77abf0fdede7d2139dd
Author: Zhenwen Liang <zhenwenliang@google.com>

USB: usbmon: don't let a blocked text reader hang bus removal

This commit registers a debugfs cancellation in mon_text_read_wait() so
that removing a USB bus wakes blocked usbmon text readers and returns
-ENODEV instead of hanging debugfs_remove().

> diff --git a/drivers/usb/mon/mon_text.c b/drivers/usb/mon/mon_text.c
> index 4c8e2518e407c..5a239cc002294 100644
> --- a/drivers/usb/mon/mon_text.c
> +++ b/drivers/usb/mon/mon_text.c

[ ... ]

>  static struct mon_event_text *mon_text_read_wait(struct mon_reader_text =
*rp,
>      struct file *file)
>  {
>  	struct mon_bus *mbus =3D rp->r.m_bus;
>  	DECLARE_WAITQUEUE(waita, current);
> +	struct debugfs_cancellation cancellation =3D {
> +		.cancel =3D mon_text_read_cancel,
> +		.cancel_data =3D rp,
> +	};
>  	struct mon_event_text *ep;
> =20
> +	debugfs_enter_cancellation(file, &cancellation);
>  	add_wait_queue(&rp->wait, &waita);
>  	set_current_state(TASK_INTERRUPTIBLE);
>  	while ((ep =3D mon_text_fetch(rp, mbus)) =3D=3D NULL) {
> +		if (READ_ONCE(rp->cancelled)) {
> +			ep =3D ERR_PTR(-ENODEV);
> +			break;
> +		}
>  		if (file->f_flags & O_NONBLOCK) {
> -			set_current_state(TASK_RUNNING);
> -			remove_wait_queue(&rp->wait, &waita);
> -			return ERR_PTR(-EWOULDBLOCK);
> +			ep =3D ERR_PTR(-EWOULDBLOCK);
> +			break;
>  		}

[Severity: Low]
Does mon_text_read_wait() need to call debugfs_enter_cancellation() before
checking whether an event is already queued or O_NONBLOCK is set?

Both debugfs_enter_cancellation() and debugfs_leave_cancellation() lock the
per-dentry fsd->cancellations_mtx, so doing this unconditionally adds two
shared mutex round-trips on every USB event read and serializes concurrent
readers of the same debugfs file even when they never sleep.

Checking mon_text_fetch() and O_NONBLOCK first avoids both lock acquisitions
on buffered and non-blocking reads while still registering the cancellation
whenever a reader actually blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222234542.3626=
363-1-zhenwenliang@google.com?part=3D2
