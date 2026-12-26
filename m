Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293902;
	b=4Nnuml7V70Ch1i4B3NVrwoHOmHNirbuRcu+eB15dSwtEuU1Cli9FNkUnvD3vTZh7S4i5
	 zKpF84+Hwmj2JiNmdejJlpnLPbdU2f+jAuyRn3fr2i78DyfNd1tj0EGPXNloMIAZzjU8r
	 dPKg3ljDiLcGESilowY3CIk+RIdsKraimWP9w+ODv+VhBzTwUlEKyRUigXa/6xjq84/oZ
	 rEeYLNOUGY8xXzROWx5fHhTBhDM2N/mfjvByWqRNWN7twlk8g6nAlGcquS821+1xaDZBg
	 yJXyN8Imivzxe84hBEj9ccp7P9hBdfijNIY8q2AZ4nlePYo6QUT2DEXEr80biZPWpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Td4TR1MalF5jRXF3vhiVPXUErXN/11Rea3/huqtuY20=;
	b=sMBY6VEJ6d3bHshKHFSysGAjJNedMh3Kju7mtFaRYZ/CzMzaATkXo2bWfqzGTjViIPfN
	 C74qr5U+8qXzw2v3L8r1130g5UpKKH2FTLz8vWH0FP7+TXE8mvtTAItFCoUDFQ9U5nhpU
	 ZUqCPNg943WH9A5tLl0tcTNxaWgLR9ogvu4l4SJKUhDuFIE09GdWmkyjv34S9iUwoSJha
	 lcApXKUyxDny1yQtHh/mQx8DyH4eWbc32Sqr31O460hqwJtXn6F4wStSMdosvjKGJfb9t
	 r+NDgkB0shKHDv3KySPc4F1eJHwxRmHAIa3XQAksAxKRmO3aLWGDnUMuA0UhqiTFX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5phNMTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5453C606A31F;
	Sat, 26 Dec 2026 14:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5phNMTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F971F000D9;
	Sat, 26 Dec 2026 14:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293902;
	bh=Td4TR1MalF5jRXF3vhiVPXUErXN/11Rea3/huqtuY20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5phNMTDeaV8GsTzzxVZZbwlRlnsKK9QbLlQGTOZQ/z3qeS6+WB+/YnLqH4vnXv3H
	 eIDx3axF6ItiSbrhOaAICMiWqpwcyL8rAep8R0Fz9J/x6uXdNw466eSFsurX6L5uuV
	 aD0iFN03E3c/uNiPdbiE0EuamYObMrEiUHIjk3Fj1AygaX+f152R/Xg+jmI5MDocvp
	 JDN5d+pMqWtM2BsBmSKuiEKKQx6OxbAte9vFdjoNR5lJsrYd9+h5cZspuDsnUFewzq
	 Rri7wSwMxkTo+roUBHrBwVmQZUUviZo2b9Ix4jSomQcM6BcKEWeSJOKwROvfJ3aOPh
	 +JdioMcu8OVbA==
Message-ID: <sashiko-outbox-289013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/35] usb: typec: ucsi: thunderbolt: acknowledge the
 cable plug modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-21-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-21-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:05:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: data race on header and sop in
  ucsi_thunderbolt_work()
- [Low] usb: typec: ucsi: thunderbolt: missing Fixes trailer for
  da87d45b1951
--

commit decf454668d339de9e1ea9216d297b5d1bc85bc3
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> usb: typec: ucsi: thunderbolt: acknowledge the cable plug modes
>
> The Thunderbolt alternate mode driver enters the cable plug modes before
> the partner mode. With UCSI this fails with -EOPNOTSUPP, so the driver
> drops the cable plugs and doesn't pass the cable mode VDO, which tells
> an active cable apart from a passive one, to the mux and the retimer.
>
> The PPM handles the cable plugs together with the port, so acknowledge
> Enter Mode and Exit Mode for them.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes missing cable plug mode support in UCSI Thunderbolt alternate
mode.  Should this include:

  Fixes: da87d45b1951 ("usb: typec: ucsi: Add Thunderbolt alternate mode su=
pport")

> diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucs=
i/thunderbolt.c
> index a419a9a4b640e..212ed421dc133 100644
> --- a/drivers/usb/typec/ucsi/thunderbolt.c
> +++ b/drivers/usb/typec/ucsi/thunderbolt.c

[ ... ]

> @@ -31,19 +32,25 @@ struct ucsi_tbt {
>  	struct work_struct work;
>  	int cam;
>  	u32 header;
> +	int sop;
>  };
> =20
>  static void ucsi_thunderbolt_work(struct work_struct *work)
>  {
>  	struct ucsi_tbt *tbt =3D container_of(work, struct ucsi_tbt, work);
> +	int ret;
> =20
> -	if (typec_altmode_vdm(tbt->alt, tbt->header, NULL, 0))
> +	if (tbt->sop >=3D 0)
> +		ret =3D typec_cable_altmode_vdm(tbt->alt, tbt->sop, tbt->header, NULL,=
 0);
> +	else
> +		ret =3D typec_altmode_vdm(tbt->alt, tbt->header, NULL, 0);
> +	if (ret)
>  		dev_err(&tbt->alt->dev, "VDM 0x%x failed\n", tbt->header);
> =20
>  	tbt->header =3D 0;
>  }
> =20
> -static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt, int cmd)
> +static int ucsi_thunderbolt_ack_sop(struct ucsi_tbt *tbt, int sop, int c=
md)
>  {
>  	int svdm_version;
> =20
> @@ -54,12 +61,18 @@ static int ucsi_thunderbolt_ack(struct ucsi_tbt *tbt,=
 int cmd)
>  	tbt->header =3D VDO(USB_TYPEC_TBT_SID, 1, svdm_version, cmd);
>  	tbt->header |=3D VDO_OPOS(TYPEC_TBT_MODE);
>  	tbt->header |=3D VDO_CMDT(CMDT_RSP_ACK);
> +	tbt->sop =3D sop;
> =20
>  	schedule_work(&tbt->work);
> =20
>  	return 0;
>  }

[Severity: High]
Can ucsi_thunderbolt_work() race with ucsi_thunderbolt_ack_sop() and
ucsi_thunderbolt_vdm() on tbt->header and tbt->sop?

The writers update both fields under tbt->con->lock, while
ucsi_thunderbolt_work() reads them and clears tbt->header locklessly.
During Thunderbolt mode entry, acknowledging a cable plug makes the
altmode driver immediately schedule the next plug or partner enter:

CPU0                              CPU1
----                              ----
ucsi_thunderbolt_work()
  typec_cable_altmode_vdm(...)
    tbt_cable_altmode_vdm()
      queue tbt_altmode_work
                                  tbt_altmode_work()
                                    ucsi_thunderbolt_cable_enter()
                                      ucsi_thunderbolt_ack_sop()
                                        tbt->header =3D ...
                                        tbt->sop =3D ...
                                        schedule_work(&tbt->work)
  tbt->header =3D 0  <-- clobbers next ACK

The re-queued ucsi_thunderbolt_work() then sends header 0, which the
Thunderbolt altmode driver ignores, stalling mode entry or exit.

In addition, ucsi_thunderbolt_work() reads tbt->sop twice without a lock.
If a concurrent partner exit via sysfs active_store() writes tbt->sop =3D -1
between the check and the call, typec_cable_altmode_vdm() indexes
altmode->plug[-1] out of bounds (aliasing altmode->partner).

Snapshotting tbt->header and tbt->sop (and clearing tbt->header) under a
dedicated lock before calling the VDM callbacks, or queuing ACKs, would
avoid both races without holding tbt->con->lock across the callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D21
