Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986357;
	b=CacFS47FZMmWDIhLL1a7pploaFJWYf87wAFdlDG8Pdf4n/fA6ddHXN3gpVygdEU8/q9h
	 uK70YfD8nTOmhGbx5U21ZmxUASFVp7CDZr53dfs+tQAVA0R/8TVjzvNFF0D8jDLT4KOZj
	 Xj5VEwuH5bfjSYvjkNVvAOrqO5AjitVGCj4pwLcfxN672OliLJizS6scUgcV/xoR3Huwh
	 0F79IHluMhGLZoT8y3TAYD7WVJ2SrHgoTvLAE/mRpMgIrcsdwJ7S6O2k60n4HLF7Gz0ez
	 z5Bqc/pHlx2RhMCwnCvS1V9vKRBsu33VdfYlop/ejL3yNErYSx84AK4qhcdYEloVmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
	b=LgVnjXBdgcN5ajhbX7hjBqxh5TKj7D1fAD64ZCaBhdnBy5H6BSxiq4zU+3IDgp5oSOI2
	 la05E6J6HA0vTMgRrPN6sDy1p+6UQBy7voZPWM5lS0sZ56mJ8z8fHlOE0O+AmTcwut1w6
	 65i6sx8Ir55Ee9EVWDBO3l2VEKPnacUVKJXSQOqc+6Q+PRBkoG4N95XMc9lbBoiBYgaKi
	 UGe46CEk/EwtM9OYnXvdzUQ8XMDOTybKuTVrkniKUqSLIMZLnXsrP5wUF9EpMDr/lbR/j
	 5bKMzbaStvc4+sq4oVD0EYv5jvT/DjJU2rZV1lsqGDz9Vh9yoW5spMlpQWncb4INSgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lsp4nuzA;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F17A606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F17A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lsp4nuzA
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9D86C3F32F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796986349;
	bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=lsp4nuzAOg+y2fAn2dYHAr+xb+SvtksGFLA6gHubGZzWzTXdlTXJ3WxQNA5L1ikF3
	 PcgkaZpCgcS3lE72i29ZV5hlUp21kwWTHeKJ12fKiosYsha9Dz9KWH9XGYy1rnJW6O
	 qom/TbLmgP/qrgDW6nBJGo1+fo0k9S9xuTw91yvG/YGbPDXr9ET1Kkg+/hNdXA974G
	 VD2L2AGlFTIIPEQCXpUDKIz1L+HJSW2bj8uI2itzEIWjqOtXNNAug19tTDnL+QwWS6
	 OYrhNBH1lMOOD0O7UVIvncBhZu12qwGRil+iwo3VhG3Bb1gYpHm6vYNPOKVE+oqzaq
	 FcNxoAPcrLxgGU6+Z+Qhrhyf6vkCHkihDHsL4xlIopulRoMTW/Xc7XB4dFI7v68DFY
	 OD5K1Cowq+UNEbyqLA/cvm4xAd5hGNc0VCPvfSvbN81Hq+m8xJsCCZg3RXS/BRI0Bx
	 xrFNQ5FMTe9o1Ui214TGyHkWg7ep0J2k0KnJ+91I7i9jRkE/qOtMqHOAoonXkYRCsQ
	 AhVC2ckJatFfDpWKiJGSNuJ4JlRtPmr15J40MxCqut2wcZGWhKjNrrD97K7RoXuYCe
	 fhzFBxcZsGr/R8+96A9q80IGcTHQACPnPEmAjw7Kg4kHzDeMs09t9nGoIy1Kwp3YxV
	 aQHUeeN2ROiu09PpZ6HPjyGA=
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso390565a12.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 02:52:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986348; x=1797591148;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ULZPqhh0Ybzl3j5Xsqwr0KiG74HRRmnLCEaDjN2injY=;
        b=j4IZEYe7t/Sn6V2JlWnt62KF0eDVo9eOp56vvwj796zqibi9ne0G4poSHYACt2zmn4
         VXslPyTkBZ9kpMAOKSLc4I1u2ROc2CyLJPnKhLkYL5jAbgO7aZ/IaLvwSoTh5IzgWjhb
         56kD/G8xAR6tCdfdONQlbL5f9OfyW+3g58J6BNxU4BW+5KMiJhwXfxj8pSL9Zvbiw7E6
         HCWBJ6jL5L1fSJaOH4uwGdPfeLVEWY9dLzFx5aMtANAcBaPP4W5GCBpxz68sw7prs7Bo
         YOYcyv6kV3T4lorSoxmf/vB8nJOECtIyH5dB95FDJose85oIAY4MCeKL4/lb8Lx5B9y8
         GU7A==
X-Forwarded-Encrypted: i=1; AL+hErGfL5QflfwMA7bs5lrHT6dEMKeN5ryBn8p43e++k6ecS+IYtI/fJTSTqhj/rBR5PeH7Hx12Npk9/84=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnPOaJRKXL/Oy84bkFvAvpfdgsqXhIJrOC+b5cmpEfoiTldGkv
	hAE5iCARLpTvMHf+1CesQE09hDD6GeGafRMAmge66w2qsVUi/7QJt/jE6Rhoydyvn8NlLbQ1f5V
	R/s5bkGhRUgeKa8BI5H1bLq8sTZmuJKq1oJm8ghY9H5/mnvgfHy+1fFRf1SmdUvlUag1m65FXSY
	XNYw==
X-Gm-Gg: AZFdTZc7/sME4I2iY5JyOA0rthQ/ymyidhWoH1Hx5K/YIvK+YF3hOcqINI2Qs3UVrGe
	HEC1XndWb9n1szOJnEsJFPVXlAZVKH8M5XENBNvkqqEkem//k8kkaqJKw+imz2GOi4rf/CzYgZA
	OSs/M205drteJSkL5fLodCeT1EK3oQNFn8lTTn3OYCckuRg7BgADGMPgjBJv+Y7pRVFvO41z8nN
	TrDOxJvChFhwG79pTHTHzzuh7WOk3TdwJDolGlg0owNJ0S3/yKVCZEr8o/CZbFPO8vcKP4rPG99
	FVSbx9h0pOhIQyZPMhcPq1eygmZ9dy12aNZHFTQYSeygM64cOPBv++oXjNIpA0Z3WzXPIU9xbOa
	d2qB0+r37pKwIOE7qSG5554eYWev943SNwJHZH7a1clhM7cUo0qsL2TK7AkgSxinQw8LN0kvKrG
	dRtuJb10KewelwzSMpsB3kVO9D8m8NohRyPpQrb9prePsrtCk9psrgUe35j4nW9w==
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr1941138a91.40.1796986348093;
        Fri, 11 Dec 2026 02:52:28 -0800 (PST)
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr1941108a91.40.1796986347676;
        Fri, 11 Dec 2026 02:52:27 -0800 (PST)
Received: from acelan-Precision-5480 (220-135-95-34.hinet-ip.hinet.net. [220.135.95.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm1837436a91.0.2026.12.11.02.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:52:27 -0800 (PST)
Date: Fri, 11 Dec 2026 18:52:19 +0800
From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
	Jameson Thies <jthies@google.com>, Shunbo Shi <shishunbo@cmss.chinamobile.com>, 
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Message-ID: <axvVi66_DU4IhgmI@acelan-Precision-5480>
References: <20261210051740.598462-1-acelan@gmail.com>
 <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMMMRMe1tKFeT0fir_cqvzGarHp=3FV-tS8k8owP988fBkFM8g@mail.gmail.com>

On Fri, Dec 11, 2026 at 10:26:49AM +0100, Andrei Kuchynski wrote:
> On Thu, Dec 10, 2026 at 6:17 AM Chia-Lin Kao (AceLan) <acelan@gmail.com> wrote:
> >
> > From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
> >
> > Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> > ordering in port unregistration"), ucsi_unregister_port() holds
> > con->lock while it unregisters the partner and its alternate modes.
> > Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
> > which does cancel_work_sync(&dp->work).
> >
> > If dp->work is running at that point, it is waiting in
> > ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> > up when the connector reports disconnected. With a monitor still
> > attached the connector stays connected, so the work spins on
> > mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
> >
> >   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
> >   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
> >    cancel_work_sync
> >    dp_altmode_remove
> >    device_release_driver
> >    device_del
> >    typec_unregister_altmode
> >    ucsi_unregister_altmodes
> >    ucsi_unregister_partner
> >    ucsi_unregister_port
> >    ucsi_init
> >    ucsi_init_work
> >
> > The altmode work itself does not show up in the hung task report
> > because the trylock/msleep loop keeps scheduling.
> >
> > This is hit when ucsi_init() fails after the ports were registered (for
> > example on a PPM command timeout) with a DP sink connected. The stuck
> > worker also holds the device lock, so a later poweroff hangs in
> > device_shutdown().
> >
> > Mark the connector as being unregistered before tearing down the
> > partner and make ucsi_con_mutex_lock() treat that like a disconnect,
> > so the altmode work bails out and cancel_work_sync() can complete.
> >
> > Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> > ---
> >  drivers/usb/typec/ucsi/ucsi.c | 7 +++++--
> >  drivers/usb/typec/ucsi/ucsi.h | 1 +
> >  2 files changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> > index cf5d3d2fd17a..ccea4e8bfe47 100644
> > --- a/drivers/usb/typec/ucsi/ucsi.c
> > +++ b/drivers/usb/typec/ucsi/ucsi.c
> > @@ -2030,6 +2030,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
> >
> >         if (con->wq) {
> >                 mutex_lock(&con->lock);
> > +               WRITE_ONCE(con->unregistering, true);
> >                 ucsi_unregister_partner(con);
> >                 /*
> >                  * queue delayed items immediately so they can execute
> > @@ -2348,7 +2349,8 @@ EXPORT_SYMBOL_GPL(ucsi_set_drvdata);
> >   * ucsi_con_mutex_lock - Acquire the connector mutex
> >   * @con: The connector interface to lock
> >   *
> > - * Returns true on success, false if the connector is disconnected
> > + * Returns true on success, false if the connector is disconnected or
> > + * being unregistered
> >   */
> >  bool ucsi_con_mutex_lock(struct ucsi_connector *con)
> >  {
> > @@ -2357,7 +2359,8 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
> >
> >         while (connected && !mutex_locked) {
> >                 mutex_locked = mutex_trylock(&con->lock) != 0;
> > -               connected = UCSI_CONSTAT(con, CONNECTED);
> > +               connected = UCSI_CONSTAT(con, CONNECTED) &&
> > +                           !READ_ONCE(con->unregistering);
>
> Hi Chia-Lin,
>
> Thank you for the fix.
> We already have "is connected" flag — UCSI_CONSTAT_CONNECTED.
> No new "is connector" variable is needed.
> Could you try clearing this flag within ucsi_unregister_port() function?
Right, that becomes much simpler, thanks.
Here is v2, please review it.
https://lore.kernel.org/linux-usb/20261211104318.898570-1-acelan@gmail.com/T/#u

>
> Thanks,
> Andrei
