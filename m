Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655496;
	b=FxYJSPkBWmQS/rU9i/sR1t8wKfk6Blx962ZWxRPGsxOMjM0lnPYB/UhBmuHWXwEVHEW4
	 X1RhDhOa6FlOdACZMv6KkXzcB2UCugmv1+oOOspdxw80yYihNJmW53mKdf3RifKJNvdcl
	 6Pk7jqSyQGTBMo86hcAT8W1y2RqZEr3v5ozauA81WDYdSpv1ZgixTtFg39pbmypjii+c5
	 XCeWACiIubj6C7X0tjJZb5lXZKNMBLR+SqAw45BiwJ3Tl3Yb4z1ga3xYPriwtqQuyAOBL
	 Kq+e656jpxVS1OAaQd3Tu8TSVfFhmXdQfy8RWPhOuPsgc+IOEjdrkc5cRYNBYv8pBHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
	b=S0yRU+KFFpXnDyklpudFb2Rk3GFg8XO2EaRsMW5kkiWwsdM6qHxmZ4ul9PRm1zNBP/Y3
	 Z13bYdcurNmiLrT5lBSiDkptXDVW3qQ9udBWx1dbSDsyi9RqBWCgUbsvCtHidSjmJaK7+
	 Vi33Xn9W4jOWueN6vjx0Vtt1ZwEk7rJOvLmKYHZpwRYNVofDKEtBUkLgs+SAmolZFsF4V
	 /f2rftN6G7Pq5eCNQoELlocuCMWR9l3uUoz28JZuvFqYXrt6KPzImbmkUmo52yg1soHT7
	 Ly3SUFT6MkxmGvDZRHcneRXud/IjndXivJIuiceuY3RV5AW5hBtQCTzLPr0MeuUZHKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gRsL6mC2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D807B606A690
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D807B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gRsL6mC2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so2326513a91.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 06:58:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655492; cv=none;
        d=google.com; s=arc-20260327;
        b=GnUJcvxj7tv7LKP6u6Nf8asiTsubjd3dj1kNXYYJ0i01cQDhoPzvVGGb/hMFifhUnc
         bhgitJpwvNW9kmxRFq5w8E5uCTQ+06AJnfvaDXkaezOBzD85ld/Eu3vJWWZpuaVfY5Cq
         +5EzUboE60fpca772kGM6Qtd3WglQjUs4fCGeTV+vHAY6nIQS1cyk8VWWHJcGPuOryoq
         sWVAUuUIgxDsm+Gmgngf8pIs5xxY2M26P720ArW9eho0BjHBtVRvyY+r7ojqhrUsCME7
         WSHB4c24PnDY2MG5WgiqHDpH+IEiNeTDOq3GSNmrq17tC7e3jS6RHV/i59AiZB+F5QP4
         Dwjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        fh=emNVF0ZCSSoT44uF7QUEvfLEwcZqq4n6B3AOuOYR/i8=;
        b=pkOycY5pPaMLHjrfuua8CJyiXh0Xfk1rT4cVznqXk47OOgYnN1kxvK2U/DXYIJOuM5
         /jd6SwgGfasElVqZAlJlyc5R+5XpRXQesPLy5W5KnJQnIZdq3IIPT3GFgV7/6NISfGba
         aQTEfMxxToRhTVl4LPCfpKWgPDhBN8IfeUuj/yNj2ZL1HqZRT66RXdn5+m/qz9iGn+xJ
         5PW9BykHdFNUm0x7FQ1/LAJS0cUoHXIfnX13octPDS4PgKkqDSqIaMPzkjVAfyOgVza7
         OVNEIbqfd4Ha0+Z4t+P6MFfdvZgpHUYqV6jQU99aAd+r5YhNFQMNXnhH7NdRcy8XmSaF
         IWbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796655492; x=1797260292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        b=gRsL6mC2ZA1CdD8P5AvTIQQ2mAcG1aJxKVb0xlyIVs5/Ctdoi2Q9DRQZfB5mSlG4Nw
         E8b6yHzjRpnofegm9oxdSpFGpyNuZzVFuBtrErGOPNTzhis+tmTFRmMdhW/ON3vhSIHz
         ZZGJyMFW1R8RVsk70w9TnhU7BFp6isQE/gEqg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655492; x=1797260292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLwVyIt9Anc5SQs5GiBvvTpbCUFphUuuk3crpWqwOTE=;
        b=Yg73lHco0sZdn1U04i01np1P7bDC60iCVIMrGpLBWKa+EC3vXprri8L4ikJ7OVasY1
         EeB9S0W0AkVvm7zqUtvZCVq9xkOyJrij1Pz3MY5cIN5rMgdlto+rSa4uCX3EhKNZUHmV
         ZaLlR1H84NjZIbe4BSyzpQSBRfhKv19wT7uXi+kyE6AJQhah39MmX6JOsaM621F+oOMH
         O6Tqvh/V3RbFe7z1kG0rTjt+QvsdRrJsJsIWWsglrn0NYgbZvq9d+0F9dKASW35qupZ0
         92XtQH5jHi28aSDuXEFDabW6LGGBNG83PDQTkngdGOhuxArnTiqBTPVkayYU2IlN/2Fc
         bRwQ==
X-Forwarded-Encrypted: i=1; AL+hErGuz9dOF8sCrQTFJe56SkD7FnhIzh0KcjlADLyDNLxuEp2rGRrCN2Q2T2NnCH3uEqRPKIHTHV1r5EY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxqqisRywoBc17L2I5vCPmzZm6qztG+7b1RJyV+NOcoJPjy4FO
	kM1ATbKv/8/hB4r34fhtgv3kE3Glq+VitkzXIAzwVCyawTwUJYlcDTCMb2NqmZJrTVMKfD3ElcJ
	Nk1pT7kJrnBHjjCBwIIwcLeR3g5IlA2WbrlFUJIGL
X-Gm-Gg: AZFdTZfvpQk3CPfeAIu1Iz8///5VKXF/0wqZLCvdGf7tKE0tV0/HODPmNVTEfOWml+w
	87A5ZqSvj+q2WpI3PIC9nNqta+PFliNtzUaA8oux/DE/DBnaVKiJWMEfpNDNGm44KpKoqKNxbGK
	stKUWk6R8ipy6WioiFRzfarP/ADG8jsGP62xsU0KwtGPZyKAT5azlE2hPyAyuiUWte5ldyv5V6Z
	a26452s2IfFX6/LokU0cWxJJFe512PdPEzH2NHZ6ZUIVFhW7G/8bI4Rkm22udXVsdnlRGv8bjiW
	jms4xYIgXK0JAuSqMH+4+a9KORdk7/xih8EWpyhDhAFPIcR+i2MIUJwYce7/cF0oS7rERibsNh8
	7p9QVAWt/TWeh9O0pHALgHvDqevdIVEHmYv7Xd+XjZg8GUifPzLFp6yiYrgMamjygrts=
X-Received: by 2002:a17:90a:da83:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3b5e05490efmr6314232a91.1.1796655492072; Mon, 07 Dec 2026
 06:58:12 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com>
In-Reply-To: <20261204012637.2469388-1-jthies@google.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Mon, 7 Dec 2026 15:58:00 +0100
X-Gm-Features: Aa3M54rBEylbWQ_pSv_EbqFoYyxl-L6HQZvB41VKjxLjHZaWGwcNzdEBF0ChMio
Message-ID: <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jameson,

On Fri, Dec 4, 2026 at 2:26=E2=80=AFAM Jameson Thies <jthies@google.com> wr=
ote:
>
> During ucsi_init(), the UCSI driver registers each connector and queries
> its initial status before sending SET_NOTIFICATION_ENABLE to enable
> connector change notifications. If a port's connection state changes
> after its connector is registered but before notifications are enabled,
> the PPM does not latch the connector change in CCI and the event is
> lost, leaving the port in a stale state.
>
> Move SET_NOTIFICATION_ENABLE before registering connectors, and publish
> ucsi->connector with smp_store_release() only after all connectors are
> registered. ucsi_connector_change() ignores events while ucsi->connector
> is NULL without acknowledging them, so the change stays latched in CCI
> for the existing read_cci() check at the end of ucsi_init(). Also set
> ucsi->ntfy as soon as notifications are enabled, so the PPM reset in
> ucsi_role_cmd() restores the full mask if it runs during registration.
>
> Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
> Signed-off-by: Jameson Thies <jthies@google.com>
> ---
> Changes in v2:
>  - Add Fixes: tag.
>  - Gate early connector change events on ucsi->connector using
>    smp_store_release()/smp_load_acquire() instead of ucsi->ntfy.
>  - Set ucsi->ntfy right after enabling notifications.
>
>  drivers/usb/typec/ucsi/ucsi.c | 33 +++++++++++++++------------------
>  1 file changed, 15 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index 9e453d216c16..3c51d1da256e 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1561,7 +1561,9 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 nu=
m)
>  {
>         struct ucsi_connector *con;
>
> -       if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
> +       /* Pairs with smp_store_release() in ucsi_init() */
> +       con =3D smp_load_acquire(&ucsi->connector);
> +       if (!con) {
>                 dev_dbg(ucsi->dev, "Early connector change event\n");
>                 return;
>         }
> @@ -1573,7 +1575,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 nu=
m)
>                 return;
>         }
>
> -       con =3D &ucsi->connector[num - 1];
> +       con =3D &con[num - 1];
>
>         if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
>                 schedule_work(&con->work);
> @@ -2126,22 +2128,6 @@ static int ucsi_init(struct ucsi *ucsi)
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++)
>                 lockdep_register_key(&connector[i].lock_key);
>
> -       /* Register all connectors */
> -       for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> -               connector[i].num =3D i + 1;
> -               ret =3D ucsi_register_port(ucsi, &connector[i]);
> -               if (ret)
> -                       goto err_unregister;
> -       }
> -
> -       /*
> -        * Set ucsi->connector before enabling notifications. A connector
> -        * change event can be handled as soon as the notifications are
> -        * enabled below, and ucsi_connector_change() indexes into
> -        * ucsi->connector, so it must not be NULL at that point.
> -        */
> -       ucsi->connector =3D connector;
> -
>         /* Enable all supported notifications */
>         ntfy =3D ucsi_get_supported_notifications(ucsi);
>         command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> @@ -2151,6 +2137,17 @@ static int ucsi_init(struct ucsi *ucsi)
>
>         ucsi->ntfy =3D ntfy;
>
> +       /* Register all connectors */
> +       for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
> +               connector[i].num =3D i + 1;
> +               ret =3D ucsi_register_port(ucsi, &connector[i]);
> +               if (ret)
> +                       goto err_unregister;
> +       }
> +
> +       /* Pairs with smp_load_acquire() in ucsi_connector_change() */
> +       smp_store_release(&ucsi->connector, connector);

The patch looks good.
But it seems to me that here we can simply assign to ucsi->connector
without using any additional memory barriers.

        ucsi->connector =3D connector;

Thanks,
Andrei
