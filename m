Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294016;
	b=c1ZeSYWOy+t4PmrQrbm3JnG2/aY57OJIVtgr9LHDoSagxxTNcF02booJamax4PWXk6zK
	 QaPmyv146/Omb8oJq3BHPtjX/pgyIeaWddXg2+ScM2QjDDggqLa71uFN7GORzuJ+w+HpC
	 8VnZwMjj1ZaPdUt/NhfcBAD6+HW7+rdepGrv8rt9Dnd8f5ats5W/B6ULlnqw6l3hcOMv1
	 FYrFcwjTyJFxBqFHyt49qc3Ga+k/AVpnHk2lLdkWDxAwVwCLnYn+I+j+ky+uE/XszANgx
	 aTsEvYYFPLbBnk/ymas8Gut92im8ah2RXBD/OHeeO0uwgW3XPDRrO4aTj35lIHsjm3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cjneae4wkreCaEKY+VMuCUQqhTY72v45TmVx+pEagIk=;
	b=kN3+LNwT7KiU19mb5yhzK+1sGZJvfKg7XhCkvtanWfW4zWwrJh7531/ycGOmr4q4rwXA
	 Hh3wBnAKQjw2vLN2sjIs4MICfu9CTpbFlytGHsGMdlaTQ/rHV/DKdIXFJSzBctjvnJuBW
	 bkfYzqm0azjFq3xoFuCEpnU+5r3hIVDUOjeHpk5+NE+moNeWOrOrmqQQakdvakv7WG/EG
	 M67nB7ftCUJ4cbBGNfOOtQ5hK2Nf7knK6xeH9K1PHxV2CL2cCk4r+C6sAZrTq7HepRwM4
	 Rj3hqSkn6+UOnAG6QwFblFRWOKtp2sM/6l83sEAbBMVe/y1xmruc5e+tVWgJCafExMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiTYeL+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E390606A31A;
	Sat, 26 Dec 2026 14:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiTYeL+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60741F000D9;
	Sat, 26 Dec 2026 14:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294016;
	bh=Cjneae4wkreCaEKY+VMuCUQqhTY72v45TmVx+pEagIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fiTYeL+50cQzaXaZQMDioWaS/qvKCLgkuEoANgW5mC0KKrrDWAm1+FhoLaEXHJqkh
	 hzHJgqPpgCGd+93R2aLC8D2/ZpHz+Ru71muj4KiNtXJb26GrccsnUL5g/W5eJpwnxO
	 nNXIthM9tnffo4TCZ1NYubkbzL3U0UPDj/u9sMTxJMEq1nVoxsZRz+kzUfsXTDLuxR
	 Lpv6h9lcpiV+gp+EbPRnGGrnqFdLC7K1lfS8qe/asuPamqqPrEB6LxALWrOGjaAhTx
	 z9YiFNxrzseJiFDX1IW4y/UIhkBLefOQjkIdWYBNm+K9ihx+6NeD2/iSlclsXqtPVQ
	 YkyinLrehdqcQ==
Message-ID: <sashiko-outbox-289017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 31/35] usb: typec: ucsi: add ucsi_registered()
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-31-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-31-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:06:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ucsi: ucsi_registered() skipped when read_cci() fails in
  ucsi_init()
--

commit 8e60a3cf230115ad54751c692ed6459bb0507843
Author: Dmitry Baryshkov <lumag@kernel.org>

usb: typec: ucsi: add ucsi_registered() callback

This commit adds a ucsi_registered() callback to struct ucsi_operations and
invokes it at the end of ucsi_init() so glue drivers are notified once the
UCSI interface is registered.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index e939ff9973519..73c36766114f8 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2406,6 +2406,9 @@ static int ucsi_init(struct ucsi *ucsi)
>  	if (UCSI_CCI_CONNECTOR(cci))
>  		ucsi_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
> =20
> +	if (ucsi->ops->ucsi_registered)
> +		ucsi->ops->ucsi_registered(ucsi);

[Severity: Medium]
Can ucsi->ops->ucsi_registered() be skipped when ucsi->ops->read_cci() fails
in ucsi_init()?

Just above this hunk, ucsi_init() registers all connectors, publishes
ucsi->connector and ucsi->ntfy, and calls ucsi->ops->read_cci().  If
read_cci() fails (e.g. -ETIMEDOUT from pmic_glink_ucsi_read()), ucsi_init()
returns directly without unregistering connectors or disabling notification=
s.

The connectors stay registered and active while ucsi_registered() is never
called, leaving early alternate mode notifications unhandled in ucsi_glink.
Moving the ucsi_registered() call before read_cci() would ensure the glue
driver is notified whenever the connectors remain registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D31
