Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488010;
	b=K2HnFfmvba5oMOsWKPGwQJmz5xKTBbXcq8aHplP1FPjYsL5EEidZbBXrBNwSnKt6tCg5
	 OsFNFs5Bc/+UVaK8mM2QYLu5aWo3eXtkz9ONBJtd9IlTEJgLnrT0F3aMjP7CF4vFqAWmW
	 tVaq+Lu0t8TSVupMCSD6CQD8p9ShCf4wdLpbXWzJbYrUoudqqkG7tF3txOy2s8A6XOMU6
	 I8TsCPXi8vbBumx9zAxWzOafHqgbJGyhxZLLVuvilf+tGWKx8nureJxaR7qY0tLAvtA90
	 01OazE9K//E2UL61pydFe+MwAE1Ctur4wTuiwGflK4S0EdU07KnJu5LbghF48IYyrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fvMr/NkSwyCmp/l+xWIw53elWbGqh/O/T3qVyRHXDl0=;
	b=26hrrX41You935XXGSpAk15vsEA/vMy2M7atHkO8CvjD+6IDzebQiETC3n7M37MMUvAU
	 V2XvLaFTnctcSjJUjZSCDfgFTG9MEpHXy5yfHeh/4VLcvrLw7l+bQk28IVrEXlJdP4X3U
	 OQqtuX+ryz/gDXtOxaQbL5osxVgMfrbUhIIhUw5YafLb7+Q7rBPiYzhd9rucvug8or/Wc
	 qSdBdpzhn0wzY7H9Y6wD+JYzmbtgsA845Tq+14xEOEVwiSzEXjuR+KM7YybXzr/AM/Ch/
	 7LOxzGI6CI5n199AKnemcqD90tM/orGl6QET883FNXi5HcB24dTXFqknwK5VS9moAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZBFVmag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE88606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZBFVmag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A99261F00936;
	Thu, 17 Dec 2026 06:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488009;
	bh=fvMr/NkSwyCmp/l+xWIw53elWbGqh/O/T3qVyRHXDl0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lZBFVmagHcaSVy5qfgmAhcotATcGzThr11wCm8XuzsLM8ei784LeprzvhUHXTr9GZ
	 oCKaDVJJxdiCFVRuOcuNFbGZ+jIn8Ai0v+01YWF+dGOBbAoegZJ3vjEOs3TxDbuZ5Q
	 9Gv2Vas9fqWCGqBIYUzYr6pFFyJ5IWZnYTKYE/dpxw+yL3xM4/wEq3G3WhIBcvXdWa
	 qldHtnWDXLgyP78J4UUz+emmlDVw8nZ4IlE9E3MLj1BXSfyckRyZXkOVEAC3ozYDIq
	 WRKdMnEoxmbWGhBcKyt987Dh7G5Y0CUClufgRA0TQCPOHHMNClpjtfaS03gH4sKrjY
	 sdlGcJzjTUXDQ==
Message-ID: <sashiko-outbox-274600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217055646.2906771-3-madhavadas@google.com>
References: <20261217055646.2906771-1-madhavadas@google.com>
 <20261217055646.2906771-3-madhavadas@google.com>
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
Date: Thu, 17 Dec 2026 06:13:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ucsi: ucsi_register_partner_pdos() drops source
  caps on sink error
--

commit 206c3c97e71d587eda4e4b8f060ed3aa24082179
Author: Madhavadas Pottekkat <madhavadas@google.com>

usb: typec: ucsi: Retry partner tasks on -ECOMM

This commit retries UCSI partner polling tasks on -ECOMM up to a capped ret=
ry
count, stages connector status, capability, and PDO reads in temporary
buffers, and updates altmode, partner PDO, and cable error handling so retr=
ies
can recover cleanly.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index dbf3a80c95618..a5226b9e3a620 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -1065,41 +1114,57 @@ static void ucsi_register_device_pdos(struct ucsi=
_connector *con)
>  	typec_port_set_usb_power_delivery(con->port, con->pd);
>  }
> =20
> +static void ucsi_unregister_partner_pdos(struct ucsi_connector *con)
> +{
> +	usb_power_delivery_unregister_capabilities(con->partner_sink_caps);
> +	con->partner_sink_caps =3D NULL;
> +	usb_power_delivery_unregister_capabilities(con->partner_source_caps);
> +	con->partner_source_caps =3D NULL;
> +	usb_power_delivery_unregister(con->partner_pd);
> +	con->partner_pd =3D NULL;
> +}
> +
>  static int ucsi_register_partner_pdos(struct ucsi_connector *con)
>  {
>  	struct usb_power_delivery_desc desc =3D { con->ucsi->cap.pd_version };
>  	struct usb_power_delivery_capabilities *cap;
> +	struct usb_power_delivery *pd;
> +	int ret;
> =20
>  	if (con->partner_pd)
>  		return 0;
> =20
> -	con->partner_pd =3D typec_partner_usb_power_delivery_register(con->part=
ner, &desc);
> -	if (IS_ERR(con->partner_pd))
> -		return PTR_ERR(con->partner_pd);
> +	pd =3D typec_partner_usb_power_delivery_register(con->partner, &desc);
> +	if (IS_ERR(pd))
> +		return PTR_ERR(pd);
> +
> +	con->partner_pd =3D pd;
> =20
>  	cap =3D ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
> -	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +	if (IS_ERR(cap)) {
> +		ret =3D PTR_ERR(cap);
> +		goto err_unregister;
> +	}
> =20
>  	con->partner_source_caps =3D cap;
> =20
>  	cap =3D ucsi_get_pd_caps(con, TYPEC_SINK, true);
> -	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +	if (IS_ERR(cap)) {
> +		ret =3D PTR_ERR(cap);
> +		goto err_unregister;
> +	}
> =20
>  	con->partner_sink_caps =3D cap;
> =20
> -	return typec_partner_set_usb_power_delivery(con->partner, con->partner_=
pd);
> -}
> +	ret =3D typec_partner_set_usb_power_delivery(con->partner, con->partner=
_pd);
> +	if (ret)
> +		goto err_unregister;
> =20
> -static void ucsi_unregister_partner_pdos(struct ucsi_connector *con)
> -{
> -	usb_power_delivery_unregister_capabilities(con->partner_sink_caps);
> -	con->partner_sink_caps =3D NULL;
> -	usb_power_delivery_unregister_capabilities(con->partner_source_caps);
> -	con->partner_source_caps =3D NULL;
> -	usb_power_delivery_unregister(con->partner_pd);
> -	con->partner_pd =3D NULL;
> +	return 0;
> +
> +err_unregister:
> +	ucsi_unregister_partner_pdos(con);
> +	return ret;
>  }

[Severity: Medium]
Does the err_unregister path drop already-registered partner source
capabilities when querying sink PDOs fails?

On a source-only PD partner such as a wall charger, querying TYPEC_SINK can
return a negative error (such as -EOPNOTSUPP or -ECOMM) after TYPEC_SOURCE
succeeded.  Jumping to err_unregister tears down con->partner_source_caps a=
nd
con->partner_pd, removing valid source capabilities from sysfs.

Because con->partner_pd is reset to NULL, each retry in ucsi_poll_worker()
and each later power-level change via ucsi_pwr_opmode_change() re-enters
ucsi_register_partner_pdos(), repeatedly creating and destroying the pdN and
source-capabilities devices with add/remove uevent bursts.

Commit 41e1cd1401fc ("usb: typec: ucsi: simplify partner's PD caps
registration") intentionally kept registered capabilities until disconnect,
matching ucsi_register_device_pdos().  Resuming from whichever pointer is
still NULL, like ucsi_check_cable() does here, would avoid tearing them dow=
n.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217055646.2906=
771-1-madhavadas@google.com?part=3D2
