Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534662;
	b=4v2UW080tmKQ7s1uKSp0jJ65yFbucJzzHxkj9z56iMWLyAl/l4p8tOR6vcxcl7SpisHF
	 z/Eo33dVU2RrHinxzBw6BQ6hMqJ8GFIBdlyJ+8nvgmgxkCFOi1pSf2wI8vd6HQBRBJzG/
	 o/jxMf4EgHISo6xeF2w42F2uyWW0y4iQtDRaN70XazEDEoNIIKr/A21X4Csr5vzjKzwqu
	 uD9yXs0+mKrL6Xqxntpah8fAWHLDnlOb/sjUQtk4WceQbK8tb2OFkjyZsfDG2s5X37H4+
	 tOF/uFfDv3wyuEfDpM6Czhe+HkXRWnvZKGE+4HmUx/875zH+lZ9j0wW82O6KE2KnLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ghWzm2WEG6JInOBBlJl5+BZ5fj5SgNxPjI0NJVO6SIE=;
	b=iV1XdZqkp6tsWtAKHgSADpqlI1dCoP15de76GnNHKTf96pZhGznis4QkPEFLsc1HT3Cz
	 360663ACv1IFcddU2YdKTMUE68J8P9kl/PU+uLoW3TfbOPeTniTqaj/7FEKxnkiUfHH1A
	 i1o9bw09os1YM5TcoCP5JEjYavr6mKmWIEqwootrnl55BwxNU9+6oBoT9f0IeIy69CFEO
	 zvPX7lluULZkQ5GVmP6DtU8YPvyU8+sfsbONd2uai5nyuvdMXPqb8voXr0wWHHU5KmSoC
	 mmVPFLz/GuZFAIWdGGHPxZ4uf6vNwbv6tZ6YahTUCVak8PGXF6T9YzYPhzA9R529UTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpyR7L1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61164606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpyR7L1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF091F000D9;
	Thu, 17 Dec 2026 19:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534661;
	bh=ghWzm2WEG6JInOBBlJl5+BZ5fj5SgNxPjI0NJVO6SIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LpyR7L1rPZXpm2Pd5sdbOCgkLI3oLtizCO6COiFjNYR1DF1dM26zOUlXKuFpJXyNu
	 FzHmduGDrchgIYdSu6cWZcHzXWcLUqKxCPnB/K1/8dFItFTuvobRNLtFq6XQewOzb2
	 6eUpTVCr5mK3zgxotZfTGb7YUoC9/nDmQAjVqXrD/JHWNOe0jZUR0I1V6iUQ2sja+F
	 LIUag+5k1vxE92K5ILzrq2iuNty2yOFKKfthg6t9WP68hdzLcwwrs1Ca4Qo2FFIxrQ
	 mHwpGJ9IP81hRfPmN6jdrNcI8o3UbBbC6E34HOmg3Abbxydb32X4zht1e/VybV6V5E
	 FCqR4FQKwjekQ==
Message-ID: <sashiko-outbox-276006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] usb: typec: ucsi: Retry partner tasks on -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217185756.3837321-3-madhavadas@google.com>
References: <20261217185756.3837321-1-madhavadas@google.com>
 <20261217185756.3837321-3-madhavadas@google.com>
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
Date: Thu, 17 Dec 2026 19:11:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ucsi: ucsi_register_partner_pdos() retries short-circuit on
  -ECOMM
- [Medium] ucsi: ucsi_check_cable() retries short-circuit after SOP'
  -ECOMM
--

commit 66bed2048a589867f54cefe67e435fb56cf112bd
Author: Madhavadas Pottekkat <madhavadas@google.com>

usb: typec: ucsi: Retry partner tasks on -ECOMM

This commit retries UCSI partner polling tasks on -ECOMM with a per-task
retry cap and delay, marks queued tasks stale on partner disconnect, and
stages connector status, PDO, and capability reads into temporary buffers.
It also defers setting partner altmode count to zero until retries finish
and suppresses -ECOMM error logs in PDO and altmode queries.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index dbf3a80c95618..cfd63c2f8230b 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -322,10 +349,24 @@ static void ucsi_poll_worker(struct work_struct *wo=
rk)
> =20
>  	ret =3D uwork->cb(con);
> =20
> -	if (uwork->count-- && (ret =3D=3D -EBUSY || ret =3D=3D -ETIMEDOUT)) {
> -		queue_delayed_work(con->wq, &uwork->work, uwork->delay);
> +	if (uwork->count) {
> +		if (ret =3D=3D -EBUSY || ret =3D=3D -ETIMEDOUT) {
> +			retry =3D true;
> +		} else if (ret =3D=3D -ECOMM && uwork->ecomm_retries) {
> +			uwork->ecomm_retries--;
> +			retry =3D true;
> +		}
> +	}
> +
> +	if (retry) {
> +		uwork->count--;
> +		queue_delayed_work(con->wq, &uwork->work, uwork->delay ?: HZ);
>  	} else {
>  		list_del(&uwork->node);
> +		if (ret < 0 && uwork->cb =3D=3D ucsi_check_altmodes &&
> +		    !con->partner_altmode[0] &&
> +		    !ucsi_partner_task_pending(con, ucsi_check_altmodes))
> +			typec_partner_set_num_altmodes(con->partner, 0);
>  		kfree(uwork);
>  	}
> =20

[Severity: Medium]
Can the new -ECOMM retry in ucsi_poll_worker() actually recover
ucsi_check_cable() when a SOP' transaction fails?

ucsi_handle_connector_change() schedules ucsi_check_cable() as a partner
task, where con->cable is populated before the SOP' identity and altmode
queries run:

drivers/usb/typec/ucsi/ucsi.c:ucsi_check_cable() {
	if (con->cable)
		return 0;

	ret =3D ucsi_register_cable(con);
	if (ret < 0)
		return ret;

	if (con->ucsi->cap.features & UCSI_CAP_GET_PD_MESSAGE) {
		ret =3D ucsi_get_cable_identity(con);
		if (ret < 0)
			return ret;
	}

	if (con->ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS) {
		ret =3D ucsi_register_plug(con);
		...
		ret =3D ucsi_register_altmodes(con, UCSI_RECIPIENT_SOP_P);
		if (ret < 0)
			return ret;
		...
	}
}

If ucsi_get_cable_identity() or ucsi_register_altmodes() returns -ECOMM,
con->cable remains set, so the retry hits if (con->cable) return 0 and
exits as a no-op.

Cable identity, plug registration, or SOP' altmodes then remain missing
(and con->plug->num_altmodes stays at -1, hiding number_of_alternate_modes
in sysfs) until disconnect.  Cleaning up via ucsi_unregister_cable() on
error would let the retry recover.

[ ... ]

> @@ -1079,13 +1129,13 @@ static int ucsi_register_partner_pdos(struct ucsi=
_connector *con)
> =20
>  	cap =3D ucsi_get_pd_caps(con, TYPEC_SOURCE, true);
>  	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +		return PTR_ERR(cap);
> =20
>  	con->partner_source_caps =3D cap;
> =20
>  	cap =3D ucsi_get_pd_caps(con, TYPEC_SINK, true);
>  	if (IS_ERR(cap))
> -	    return PTR_ERR(cap);
> +		return PTR_ERR(cap);
> =20
>  	con->partner_sink_caps =3D cap;

[Severity: Medium]
Does ucsi_register_partner_pdos() silently short-circuit when retried on
-ECOMM?

Before these ucsi_get_pd_caps() calls, ucsi_register_partner_pdos()
assigns con->partner_pd via typec_partner_usb_power_delivery_register().
If either UCSI_GET_PDOS query fails with -ECOMM, con->partner_pd stays
non-NULL while ucsi_read_pdos() now suppresses the -ECOMM error log.

When ucsi_poll_worker() runs the scheduled retry, the leading
if (con->partner_pd) return 0 check exits immediately as a no-op.  Partner
PDOs then remain missing and con->partner_pd stays unlinked in sysfs
because typec_partner_set_usb_power_delivery() is never reached.

Likewise, if typec_partner_usb_power_delivery_register() returns an
ERR_PTR, con->partner_pd is non-NULL and later calls also return 0.
Rolling back with ucsi_unregister_partner_pdos() on failure (and clearing
con->partner_pd on registration error) would make retries effective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217185756.3837=
321-1-madhavadas@google.com?part=3D2
