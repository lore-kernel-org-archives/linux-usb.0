Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310049;
	b=heQIpSRzjiM5xSsGKdLkJrvEnX//Z4vUzE3q6qPqNbY4TVC/ePAbGnFv58olQr+UV31l
	 BdXZZr0Dv+IaqzprhLJDD/hfv6XwyX6SWQkpgTK5nQKgCI/ee4qTeU6q+CBwFAfAi4qbB
	 SPaz+q3V1MAeUDgB9gujTQCnt79RxlGz2U5HTsd9AvVJu/+r6KpNvqjAk5Z6cEajn/IOC
	 jwHCDy9wKvUzRxESt/qZSoL7fj/GfaguSwoFkPaMLXdvktVW74HvNIdaSvhvx9JOnEC9i
	 sb6WqleMTRaZKeO1gykdZa74etku0sbZAd4lW12qMp35g8qMOsV/d0bVvIUK67EVaBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
	b=NZoPInWAbmNgJZGlRNeijNbDqCUF2QBGENRurYWunrGlvMS+JgzxTRlNJYluO+n1wxxc
	 FmfZUVglXD9n6zzqgTxvseVgdJq7GjhvZoAk+mtzfjnBH/sW1LnZUKSauqRi5IsRAKrYQ
	 e9EaxfdkuXqjVUfypIpuPjScJBt16FmBu5CpejoDALImUAsWldw8RL578cNNvmE4xX5xS
	 C7YXBfgrdeq7qjqR27Yk1UEXmCcFYcSxYqVsE8h4R/nR7pk1viJcVA9+ZEHlZ12yG+fmp
	 K/QeO/nzWagTs8HAiU5uf3K1hTkLzF6J6p5N39c0SC84TU5fcZvXVr1wTFrCLkAyZBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S6+D0MPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF47606A32D
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S6+D0MPE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so78646115ad.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 07:00:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310048; cv=none;
        d=google.com; s=arc-20260327;
        b=NuafCz89w9ziyKpPPeEBuq3LoRmoz88rucwEESwa+gEHXglTL3ZZzgjxFp77ByxMmY
         H5KIEBlisFdeRxifw11/VGaxS56yx6GPj+3VSd7+9o/Rr0fEbsSvswTxX7GuwS+msUPV
         S64c+nLxv077tYxp53wv3yY4in7t8P1eEO30pVgl2tUThP4BUS3sCxphYuYQo6He8Iq2
         wE4GzyFvqAe5uxAYoyfzUShrmQerJ1pvZn0qf6qdKhFvttC16VIlJsb8opsxPU98fUd5
         J3HHMOpdjGfoCKC7zYHY/Hby60IlUcxICv95y+FGYuSkEzziIUZXjar3RjYukj7H0yOL
         uUlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        fh=xg20NWVbJlC6X7okpBIkEXpOfrbx9J+yyVYikiImStQ=;
        b=MZLHP50KLy56Akcyg9BJa5Z8S+/QIwV5mHUEGZl7g0fbj7UX57AiONGAaQ+b+l6BjQ
         DWF9ih07coLWZF2OfOQQC+EWHz2gzjX3c9F1rF0z/25MjbNA9Xa4xDlI+ZEEjZDxEU0R
         YZEPPMYqkPturMsg4z+HORwIghk3lWYzfw0Eoa8kJVAkk+W0WJ5Zvsbc91hQdXVTqdWv
         2cjXO78L9ozDe3JrcJ+rui6WAB/TU0algSaGNi/UJnUndtrGKQvwL8cnZ2M0v8qoUebh
         FIspWYoe5LxJpdR3Ef49HYn5joVL+m5scn22FT9tZ0bzmyQep4llpvJyYraKYok/D03S
         /qkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796310048; x=1796914848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        b=S6+D0MPEGtse2c6fXLPQ1REZLSi1HGRR2C6d8Df2QGSTXlo+YhufeEbRnZ/DsBAPJE
         jniV0w2x74Udr3rD7wsnsl44Pnl3VcsNkwJGYaa7XkBy6dcXqU89qTlKj6G0Xrjfexyj
         V7X9oRRccRLweDq5S18UH0VpvtvskoJte1eQs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310048; x=1796914848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        b=SsFGJP7TD3MCFEWM4pY1lmlpbX7IXtHwucq2NU8OBCv0FdRVyZLQwUFDS+gOtxAymq
         tcawfd4zWkjJkxPYIhsZyccIU+z/begO/CHLEbipoKXjO1gnFZX+SKuvceK/cWWoigTq
         ohRnGUvEpDaEtxviNcZ01Ust9ISRhk338PCWihDsF3F7eMJheuJVB01F0siBffeVoapX
         wpYuepQJCcLxZ4nFjx5vBClFMeW0qPJqDnMkwkj0NUWH5+2u48X755srSW3j4PPw8etW
         r2h5UoO1vzNHn78MN57fQ9xn4mc4j+JpgOYiTRNIIjcL8iF9fyXKJpw21/Sf5/+BTGHq
         L5dA==
X-Forwarded-Encrypted: i=1; AL+hErFcN6PGPml+3pVwRZCJc+GXdjAJ/AePjEGZHSa60ddZpoNcUwC/zszSP8IkFn4jJlY+RrzFdcGfBzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kWfBfO/0owkbJ+xIWmsFUOCZU+0HSG5JFV9I7jEwRAil5vJRV
	s8BWYomrbJKiACFW6BgD4/ErZccuibqh2sDrf9m+ZZFo0VKZ1nROpeLRqHoMHTJcCWLTFe1sDAw
	/W6nYv1RE+tsOiERzTPSpqdzUMlc/isgB7zWnjw4f
X-Gm-Gg: AZFdTZfQwPIEf6Qsj2y7oaIfvcAFXp7sqhzePSqxmI94bxGXL8L1KJ3HuUrm/U84DlS
	5wxp+qfjfRmuuou1caZeyEzauXLNc8ANXKKv61vmu27nl+UEpTR1peFef5oIPjvXJUZXbg67i0t
	lXx/8Av4JhG12IKB3DjpW+GRWxSz8TQCct+LDbK9BYcidm7D2B8FCZfWEiULyUtJ2NBmbQe5JrF
	LOHhyWEE0tLjHOpwZS2oyuL1H0k6tvF7m4ghDlXdjsin2Zg5jeQP3fqm13FzNmGgl4WgwoG9Azr
	5/v7sqTq8bheCgrogjEHhGaHHCWgYPIjKtXAzhxGCl4M4M4XPtrGRuaFvhnHzcMHUr99Msgk2r0
	N4ReY8F3ShTQCWw/lfjsLEpxKWUvpNqjpPEu3X7ydvkrTHMYlD8pHk1jpZ4HiCW08tNM=
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr444744895ad.1.1796310048221; Thu, 03 Dec 2026
 07:00:48 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com>
In-Reply-To: <20261202220649.4142702-1-jthies@google.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Thu, 3 Dec 2026 16:00:36 +0100
X-Gm-Features: Aa3M54pEQ8RSGXMOOz0BhK0tQsXnVzquLhRHUNlVP3Hk5beINiq6dDaXeTVQ8V4
Message-ID: <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jameson,

On Wed, Dec 2, 2026 at 11:06=E2=80=AFPM Jameson Thies <jthies@google.com> w=
rote:
>
> During ucsi_init(), the UCSI driver registers each connector and queries
> its initial status before sending SET_NOTIFICATION_ENABLE to enable
> connector change notifications. If a port's connection state changes
> after its connector is registered but before notifications are enabled,
> the PPM does not latch the connector change in CCI and the event is
> lost, leaving the port in a stale state.
>
> Move SET_NOTIFICATION_ENABLE before registering connectors so the PPM
> latches any connector changes in CCI during port registration. Keep
> ucsi->ntfy unset until all connectors are registered so early interrupts
> are ignored without sending ACK_CONNECTOR_CHANGE, leaving the change
> in CCI for the read_cci() check at the end of ucsi_init() to handle once
> registration completes.
>
> Signed-off-by: Jameson Thies <jthies@google.com>
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 21 ++++++++++-----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index 9e453d216c16..ced04c2b66bb 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2126,6 +2126,13 @@ static int ucsi_init(struct ucsi *ucsi)
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++)
>                 lockdep_register_key(&connector[i].lock_key);
>
> +       /* Enable all supported notifications */
> +       ntfy =3D ucsi_get_supported_notifications(ucsi);
> +       command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> +       ret =3D ucsi_send_command(ucsi, command, NULL, 0);
> +       if (ret < 0)
> +               goto err_unregister;
> +
>         /* Register all connectors */
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
>                 connector[i].num =3D i + 1;
> @@ -2135,20 +2142,12 @@ static int ucsi_init(struct ucsi *ucsi)
>         }
>
>         /*
> -        * Set ucsi->connector before enabling notifications. A connector
> -        * change event can be handled as soon as the notifications are
> -        * enabled below, and ucsi_connector_change() indexes into
> +        * Set ucsi->connector before setting ucsi->ntfy. A connector
> +        * change event can be handled as soon as ucsi->ntfy is updated
> +        * below, and ucsi_connector_change() indexes into
>          * ucsi->connector, so it must not be NULL at that point.
>          */
>         ucsi->connector =3D connector;
> -
> -       /* Enable all supported notifications */
> -       ntfy =3D ucsi_get_supported_notifications(ucsi);
> -       command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> -       ret =3D ucsi_send_command(ucsi, command, NULL, 0);
> -       if (ret < 0)
> -               goto err_unregister;
> -
>         ucsi->ntfy =3D ntfy;

I wonder, could the compiler or processor reorder these two assignment
operations.
Perhaps it would be better to perform the ucsi->ntfy assignment
later =E2=80=94 after `mutex_unlock()`?

>
>         mutex_lock(&ucsi->ppm_lock);
>
> base-commit: 9357829ac604c28510b71b154cb6630af81226ff
> --
> 2.56.1.911.g883d8bcb20-goog
>

Thanks,
Andrei
