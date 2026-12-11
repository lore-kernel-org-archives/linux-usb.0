Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990752;
	b=XqH/5kcMSrbC13x3R13fUd7FxZPwo1+zdm4DbOZIvFAngfoANs5CtHlpmB+zda4jyi8z
	 6JENrSdWHjsAwgsjY3aBMkHZJgiePqgcSDtX/xpnZ+1m9ogXeHG7ZEQ5ec/i1Y0SXHhsC
	 Y7RM+2VNrrjaug3vZP6prGJ6qILaCdkLVpDKYOuIBjoVOiBQPzmNrW2eaAVWXuGgj8YJL
	 bVN67P1L+UTklrUXbUl2UEef/vEantiqCV1r64DXxNksP5AePXMycRtcmhxR3CHl2gNWV
	 p5ehtc32I8y4i620/SzknBPMXRBapimBnydfOBHeEqRp4jgJNZAVD6mNnyaraO+Ye6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
	b=lEdxQrnQMROUPKd1pxrE1BlBiwSOnc95X77tbJSis/APE6UtsHi+cIr/j2m3FYAvVCzI
	 OEnBf6sW6AUybPXFqnild+atEfHfMLBiqo1xTeM8lruIiNwhoyQKqQX6BC7RXvJ+U69jt
	 ym3EJBbKnNjwcQ46GIRWtt0Q8xWalFSmLjUsaONOLJd8fjXQbImm0xCQtuRG/GuC0sVQJ
	 Vdv79LVDtO26hoj+si1y4SGZeYKtTc+mp0bvvjhPAbzCqsnQLQdJqXPMLDamhHDtZUPKB
	 wM5NvJtCxmMDwaR9F3ObOqPj+d63s93ZUgMfB06IFxaHufsN2IabdqcIyczL5VCC2ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aLVWXl3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8403F606A33C
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8403F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aLVWXl3U
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd69954c755so635552a12.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796990751; cv=none;
        d=google.com; s=arc-20260327;
        b=OrywLUM3hs+1v/b5UqES0BEQ9Y1S+BVkdPI0fzwCfzMd4pQ+xZLS4BRK+02rS5YIDn
         hiZx1CdZljJD6UVYzXmh2CtSfVvzwHUxIcdXdTlGZnvgMAUVNym5jUDzP0+dGl47y52h
         0vST9YaeYvnWqL2aB28SC6uAFccAnGvI46xmkzcA5wAnJPsGO/1A9dCHu9vJ1KeeQDfP
         6JfBU+bIWg/kBnrfz1fVTqx88Rn4rGe9Dagh6rplzaTE3xZmwnG91K9EfgxB5pNSF5qv
         mneebU7A0WfU0BKWuTkD/XqD/LfbbPTT+D4OfIQ3NvIfZmJ2N3MfiZm0P5N+nEU4acZ5
         /lAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        fh=yPa/OSUX8Io7diXYWOx2lcmtZe1MHI6ChM4RxEetTxc=;
        b=GTRHSkAa04PhFiBxskL+NVy+d9UeSvfeix7mmEA3umjhevc3y5qPMkGVuQQXgFNoNP
         7Wb8aKcQKEZB6j7ArBAO/VuMDqe40lVd53Xid/4V5Co4SWG5fKywSvKw6ehOw3H5cv/w
         jn3qriRIYIGxP6B1xh0k3h3yb5hwCa1JSiuWckJY2AIQJaGfM0f4vShgFVmTR0ur7w6D
         gT9CWETzNV4yvUWwQOvRpAVSZ2G2JJIStmQtR6QnfEUi9U9SzZDXN3sXXuYCH7FwIL7U
         1u2x/i/nOoOmDax2LvOSIdV8L79hKiKrW8At39tbTXgg8dZTLf/8KPZfQUqTwFwSXmW3
         hFOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796990751; x=1797595551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        b=aLVWXl3UIJNpzNhdx+H69EK41AN+66030U5pTNmZdtgV3Xa0lmnFJzsWE+74ka1REZ
         okr+9mVKv1QxVY24DqOK9kMKMN+7SxPHQ+vglJu9qOIWUlLLuI9Kg7gtx4GlvLbq92QC
         8ta8LP0UTMtZucyP2eeVPHnHUB6FHbSmvabEw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990751; x=1797595551;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlJKQd7A8NmYOdFCen8QL/Hzk2xLQx5UMJkdQcEOU0g=;
        b=yzH3/16bJU708PnzLqyhW0dyuSz+OXfgArb7/alqdRh4OG+DSqA7Dio60qPn18U2L9
         QVgbjXbHeTYiMUokrABkq+Tlnd7K8BS7NYZ1TJCVCXIk0f2/2H2MGPrR5c+IWfelXTIb
         WpSaggfUgQkCGWebU7r+b2hej+H49tOa0wUt4CWrqiPKkLXKqzKu6xZusmaWlAdhtVBU
         2oH9wArZPxDPpZVvCD3GBB6J5gNzREHmcTnll71OZSCnlDngJnX8KNOfvf92VSLserrB
         p0r+Dxs7sH95YOv6SPpSxGES2LtEjlTtOuqYnsHuMUXkNvbKvE/FwqWL73PKcRPuVOGx
         6RGQ==
X-Forwarded-Encrypted: i=1; AL+hErF64HMtjKmzyd4OT+bUKV+G9jPok8zdLT4M9lgEnFNn6bwXlU4ScLJLxAGDKALJ0MNS6hmyz1v3M44=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWfFyUtLFMj/ew3TRASIfcSgrKDmGdajzIhUUodXLVda2obeGy
	FW1O4g3OnCg1dy0t5KwtGVr8oPTp6HZFfpqkk1/CfTpqKFrnMpcfp79Jq2GLV7s4q7/9w+27Qto
	pz/767+Ks52AL0bOZp5Oeu7U3k3MV6YTLxb6XIpOe
X-Gm-Gg: AZFdTZdf7cH8pxgFfVpwOu6glvoMmP2zTpgl28wVdJlYPJgw4g0OtOdO6EfVUwAPcVC
	mARyqU4wOnHj8/48mbqKYovl9mxe5qqn3gipMBS5toSVajkylMRYSs7ZeBDC0VfwL6FwnGibbNe
	osb2qKMYHAS0Ihx2SPhSzW8a2KXxI7+X7BjAcB7m6ZIp6bswEOG7uqktuTSTRRSCZ4qavsRC3Cs
	/nAdFuVh5pj0DijttoP0YW66rN1hfjuj433tRZDxfbbSQDm3RTELNjgE1HyhX4O8qqBlS00EBgq
	nOPj2A/vMf35eERQmg6953Nro93/0kYKYKKYu1ZY+IPo2cRT3xJ3Ew91eNPGIEoc5Uv/hvGS5mF
	izT0k+uVA4o6U/aQ2s3T7H5XAQr6yka134PO09zlhK0QYYlWUvxDMRkbVIhm5I9fQYZUYDZZliZ
	AhOgNWrA7iFOfb
X-Received: by 2002:a17:90b:2d4d:b0:3b1:3598:f881 with SMTP id
 98e67ed59e1d1-3b8ba862442mr2187057a91.53.1796990750850; Fri, 11 Dec 2026
 04:05:50 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211104318.898570-1-acelan@gmail.com>
In-Reply-To: <20261211104318.898570-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 13:05:39 +0100
X-Gm-Features: Aa3M54rLMsRQqqbzY69-PnT20df49EK927bxjv6UZlIUVTyBrwTI5w62gvPro3M
Message-ID: <CAMMMRMfC=eU570b2zofWPNNaE4oFKpyzhH-oX6r2SdBz2mFOPQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	linux-usb@vger.kernel.org, "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmai=
l.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
> ordering in port unregistration"), ucsi_unregister_port() holds
> con->lock while it unregisters the partner and its alternate modes.
> Unregistering the DisplayPort partner altmode ends in dp_altmode_remove()=
,
> which does cancel_work_sync(&dp->work).
>
> If dp->work is running at that point, it is waiting in
> ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
> up when the connector reports disconnected. With a monitor still
> attached the connector stays connected, so the work spins on
> mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:
>
>   INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
>   Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
>    cancel_work_sync
>    dp_altmode_remove
>    device_release_driver
>    device_del
>    typec_unregister_altmode
>    ucsi_unregister_altmodes
>    ucsi_unregister_partner
>    ucsi_unregister_port
>    ucsi_init
>    ucsi_init_work
>
> The altmode work itself does not show up in the hung task report
> because the trylock/msleep loop keeps scheduling.
>
> This is hit when ucsi_init() fails after the ports were registered (for
> example on a PPM command timeout) with a DP sink connected. The stuck
> worker also holds the device lock, so a later poweroff hangs in
> device_shutdown().
>
> Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
> before tearing down the partner, so ucsi_con_mutex_lock() sees the
> connector as disconnected, the altmode work bails out and
> cancel_work_sync() can complete.
>
> Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering i=
n port unregistration")
> Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
> ---
> v2: Drop the new 'unregistering' flag; clear the cached
>     UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
>     as suggested by Andrei Kuchynski.
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index cf5d3d2fd17a..ae53c4b0345d 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2030,6 +2030,13 @@ static void ucsi_unregister_port(struct ucsi_conne=
ctor *con)
>
>         if (con->wq) {
>                 mutex_lock(&con->lock);
> +               /*
> +                * Clear the cached connected state so that the
> +                * ucsi_con_mutex_lock() callers (e.g. the DP altmode wor=
k)
> +                * give up instead of spinning while the partner teardown
> +                * below waits for them in cancel_work_sync().
> +                */
> +               clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);

I=E2=80=99m not sure we need this block comment here since the commit messa=
ge and
code are already quite clear. Everything else is fine.

Thanks,
Andrei
