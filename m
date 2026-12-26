Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294254;
	b=YnDljT6g0Xh1tcboxDez7mv1A/rMLwrVz/08hau1GBkdqjrbxzMVLxcJzaETHxeenltF
	 ntXSO1Vnaafa1WH+v06LJfyAz5kFEqdrbexBVcwYN8SozrdWbrJeSb5YCps+SlmQi3HEJ
	 gtnGDbhzBjmsCSN9jsehXntCrCJ/2jOF08k5JQgALQa8WtimvGGinWbwfk6RVlu5fViC6
	 ItKLs7e8+hgwJaSamf1RIUt0wHkvOKaZkac2QQRFA2+5K6Aor8uxkLaGPdRi2IIp//sWO
	 +jHSzf4P4x8LK75gye2Ke+umwwVtjdIWRZ6r9+ZuJoPsIGNIA0v2zWI8M1vcVTqSkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xs7aCdqPobEHq30KznkOVI+UJm22dfdNlvpV9egSl/A=;
	b=RoWYhdml7WFA2ofw8EXJiQos2EXHrgNRNzxaN2tmW+3Hbyv5BX7DfsvdS2DzJOuqvvFd
	 3PRaYsFiVS0TeIHzbnrit52sI6dKup9973H7v9BX8HLGjgbIypyUypO1ojbY1Pdo4Rbpp
	 8sS5YbXAyuJsX3XTFEkpiDgosyUnCGkw4u2D5cKzJzNFtCSOKV5+G4PsQkxXEExQGwiVm
	 CyUVnpby0s9CnLf/epk+IKRAmiUGNnnoJMmrhxhgAmXyyFkzpMdrK4/Uf2XOtSWlbJWE5
	 59g2FIgR3UTNKzQcA3N4CRdc9hPwyshu2Y1JQDeha2jXByv+ZgdUXO2BKtjp9TN7+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVSV0Tu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD3A606A31A;
	Sat, 26 Dec 2026 14:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVSV0Tu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BF2E1F000DA;
	Sat, 26 Dec 2026 14:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294254;
	bh=Xs7aCdqPobEHq30KznkOVI+UJm22dfdNlvpV9egSl/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LVSV0Tu676p+KiOVCnBmKi5j+smTNVwxgslNttNuYEdLO7CJM0wcP1ldV9oNpE3+y
	 aBfEXTYeWbYyO6+m9QWIYqjRyo+dK7gSnLaUP8E9tMVuHwGYsGGxPexZPqXhNIB5Cg
	 vSz5035gibUC33EDDtxCyeoNJtEwmepMo+Dx8kSft2Z6h/IcVmly6i2nRI5WWuVjBz
	 BZy1W9CZS9KwKsdSJpDc5j10JIFDYNphyVFQS2dtAkn8bXq3lMSvdwKwy0099WYats
	 e0UzwUDlcpdqLyyxdSrb29uC4bR69r4cHMNTrAOmmYcIiyupa4BVZSPFqH/RzsSfui
	 kfq8gkacrJ3iw==
Message-ID: <sashiko-outbox-289023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 33/35] usb: typec: ucsi: glink: simplify notification
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-33-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-33-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:10:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: typec: ucsi: glink: UAF on remove via direct
  ucsi_notify_common()
- [Medium] usb: typec: ucsi: glink: missing msg->receiver check in
  notify handler
- [Low] usb: typec: ucsi: glink: %zd format specifier used for size_t
  len
--

commit cf1adf4e4c4598089f8859125d4310a3af31256e
Author: Dmitry Baryshkov <lumag@kernel.org>

usb: typec: ucsi: glink: simplify notification handling

This commit uses the CCI value carried in UC_UCSI_USBC_NOTIFY_IND
messages directly on all platforms except SC8180X, avoiding an extra
RPMSG read round-trip via notify_work.

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index 470745d175c53..03a525f3792f5 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c

[ ... ]

> @@ -300,6 +301,21 @@ static void pmic_glink_ucsi_write_ack(struct pmic_gl=
ink_ucsi *ucsi, const void *
>  	complete(&ucsi->write_ack);
>  }
> =20
> +/* used everywhere except sc8180x */
> +static void pmic_glink_ucsi_notify_ind(struct pmic_glink_ucsi *ucsi, con=
st void *data, size_t len)
> +{
> +	const struct ucsi_notify_ind_msg *msg;
> +
> +	if (len !=3D sizeof(*msg)) {
> +		dev_err_ratelimited(ucsi->dev, "Unexpected notification struct size %z=
d\n", len);
> +		return;
> +	}

[Severity: Low]
Should this format specifier be %zu rather than %zd, since len is
unsigned size_t?

> +
> +	msg =3D data;
> +
> +	ucsi_notify_common(ucsi->ucsi, le32_to_cpu(msg->notification));
> +}

[Severity: Medium]
Should this check that le32_to_cpu(msg->receiver) equals
UC_NOTIFY_RECEIVER_UCSI before passing msg->notification to
ucsi_notify_common()?

Previously, UC_UCSI_USBC_NOTIFY_IND always read UCSI_CCI back from the
PPM buffer, so a notification for another receiver could not inject
non-CCI bits.  Passing msg->notification unconditionally would let a
non-UCSI notification trigger spurious connector change work or complete
an in-flight UCSI command early.

[ ... ]

> @@ -352,6 +368,24 @@ static void pmic_glink_ucsi_callback(const void *dat=
a, size_t len, void *priv)
>  	}
>  }
> =20
> +static void pmic_glink_ucsi_callback(const void *data, size_t len, void =
*priv)
> +{
> +	struct pmic_glink_ucsi *ucsi =3D priv;
> +	const struct pmic_glink_hdr *hdr =3D data;
> +
> +	switch (le32_to_cpu(hdr->opcode)) {
> +	case UC_UCSI_READ_BUF_REQ:
> +		pmic_glink_ucsi_read_ack(ucsi, data, len);
> +		break;
> +	case UC_UCSI_WRITE_BUF_REQ:
> +		pmic_glink_ucsi_write_ack(ucsi, data, len);
> +		break;
> +	case UC_UCSI_USBC_NOTIFY_IND:
> +		pmic_glink_ucsi_notify_ind(ucsi, data, len);
> +		break;
> +	}
> +}

[Severity: High]
Can calling pmic_glink_ucsi_notify_ind() directly from the RPMSG
callback cause a use-after-free of ucsi->connector during removal?

Commit 63b269ec537d ("usb: typec: ucsi: glink: fix use-after-free of
ucsi on remove") added disable_work_sync(&ucsi->notify_work) in
pmic_glink_ucsi_remove() because devres only unlinks ucsi->client after
pmic_glink_ucsi_remove() returns.  Bypassing notify_work reintroduces
that regression on all non-SC8180X platforms:

CPU0                              CPU1
pmic_glink_ucsi_remove()
  disable_work_sync(&notify_work)
  ucsi_unregister(ucsi->ucsi)
    cancel_work_sync(&con->work)
    kfree(ucsi->connector)
                                  pmic_glink_ucsi_callback()
                                    pmic_glink_ucsi_notify_ind()
                                      ucsi_notify_common()
                                        ucsi_connector_change()
                                          schedule_work(&con->work)
                                            <-- use-after-free
  _devm_pmic_glink_release_client()

ucsi_unregister() frees ucsi->connector without clearing ucsi->connector
or ucsi->ntfy, so a notification arriving before devres releases the
client indexes the freed connector array and queues con->work on freed
memory.  The same direct callback also exposes ucsi->connector during
PDR-down unregistration in pmic_glink_ucsi_register().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D33
