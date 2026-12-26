Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293525;
	b=D56xTFaaUwmbrJgkD7u4C64vcD8W7LopKEtanZMjCxIQg4qY6qm75qwEyD8/uA5DWxIJ
	 RFyK4FRns0C/SkUxvfWCg9Q8s6lkpHw/FyMdjxragdTqzxmvmma/ZexXw9U7kSOGEbq0g
	 xezeLkLb1NIVioe6d/+2BsaNy6qZwbPY/KbU6GejknGHppspL6B2i0HLOHSXhhbn+4xY2
	 5RPFIYw0rLFeAfA2fhNryjzK9anIAa30aQvibTEpb4h2EOn+SLdG2GM5reYoXU7cf1ASm
	 sxdK1L53JmVwNR++tfZ4rEoX3rABlNkVHCybEfxMMRpsp3awLBmMEMgr2TP7QZNuBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3VAwOJCt5bZmxLHsbcXnseXe0kSMtkmVIMlR3YSBL+k=;
	b=i+/sl6ODldU9V0+NF9V4F2hvFQPd4dYl//utca1j/yvUVMjIbk84TZVUBW8lrmHkB6H4
	 nGGyiHyFnQ5Z/nNeZQKvNQCz/2Y/ysz+8uJBvNmnlqjLXStJjiaJo3yhtgx+oEKXpy50+
	 oP5gs/QeNt6qOvHQ/2fd+zmNxEe1LxgCP6/3pQfkyjA5/hSrrBUDk0LseQ3KtntFg13AS
	 x4Zj0a2OxojIXMKUaRsy+iU+lclUfv6rm45iZB8gtFDStKGRK8sCIfYnmzLu1kA6t3WI6
	 snA2QngUQZKNi16z0ORSicrF2cSavXFX7+xdbjPmfCUL4AeQtVbCWc+eOONvNmL9u/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSQkegfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808C4606A31A;
	Sat, 26 Dec 2026 13:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSQkegfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3B71F000D9;
	Sat, 26 Dec 2026 13:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293525;
	bh=3VAwOJCt5bZmxLHsbcXnseXe0kSMtkmVIMlR3YSBL+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSQkegfgrg7ARYWc0tjHi3UFjHnkYxucDVcL3/R0F8kb4PYiFyMR6iO40OOjuMQ2/
	 BV5mTiC9knPfVD3WlbeZ+IDkpK1pIfjE3AqDcQdYlCpClPdD/0w6GAezHuFZzct/l/
	 S5HHTRGDTvM4tK19mVOv4G7q+dm3USRFjYXWxo7Iy3yxSW/J9R5LpBChHcLyaLJP4M
	 NGRgJw6rYUg4ui96mpCvC1ijEaO/GXqp5Ms2Q+udpCiUoIYikWxGiVV/01V4gkJSZS
	 bpkrtkhkF3WD7a4XPgroP/pRFNHLlFMJmQJM0x0QFZ9EPSrxhHLI39iRuGOcJPD8KC
	 NMJdkqWQKTTBA==
Message-ID: <sashiko-outbox-288999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/35] usb: typec: ucsi: glink: check message data
 sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-7-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-7-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:58:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: typec: ucsi: use %zu instead of %zd for size_t len in glink
  ack logs
- [Low] usb: typec: ucsi: field-spanning memcpy read in
  pmic_glink_ucsi_read_ack()
--

commit 6ae2d9bf06dcdf0caa19d90bd509cf516f7c6853
Author: Dmitry Baryshkov <lumag@kernel.org>

usb: typec: ucsi: glink: check message data sizes

This commit changes pmic_glink_ucsi_read_ack() and
pmic_glink_ucsi_write_ack() to take a size_t length and validate it
against the expected response size, dropping the previous length clamp
in pmic_glink_ucsi_read_ack().

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index 2696e0b978f66..a9afb0224d44b 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c
> @@ -238,7 +238,7 @@ static const struct ucsi_operations pmic_glink_ucsi_o=
ps =3D {
>  	.connector_status =3D pmic_glink_ucsi_connector_status,
>  };
> =20
> -static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const=
 void *data, int len)
> +static void pmic_glink_ucsi_read_ack(struct pmic_glink_ucsi *ucsi, const=
 void *data, size_t len)
>  {
>  	u32 ret_code, resp_len, buf_len =3D 0;
>  	u8 *buf;
> @@ -270,12 +270,10 @@ static void pmic_glink_ucsi_read_ack(struct pmic_gl=
ink_ucsi *ucsi, const void *d
> =20
>  	resp_len =3D sizeof(struct pmic_glink_hdr) + buf_len + sizeof(u32);
> =20
> -	if (len > resp_len)
> +	if (len !=3D resp_len) {
> +		dev_err_ratelimited(ucsi->dev, "Unexpected read ack struct size %zd\n"=
, len);
>  		return;
> -
> -	/* Ensure that buffer_len leaves space for ret_code to be read back fro=
m memory */
> -	if (buf_len > len - sizeof(struct pmic_glink_hdr) - sizeof(u32))
> -		buf_len =3D len - sizeof(struct pmic_glink_hdr) - sizeof(u32);
> +	}
> =20
>  	memcpy(&ret_code, buf + buf_len, sizeof(u32));

[Severity: Low]
Does this memcpy() trigger a CONFIG_FORTIFY_SOURCE field-spanning read
warning under W=3D1?

In struct ucsi_read_buf_resp_msg, buf is a union of fixed-size arrays
followed by ret_code.  Every branch sets buf_len to the selected array's
size, so removing the clamp leaves buf + buf_len pointing
one-past-the-end of that member.

With zero remaining bytes in __member_size(buf + buf_len), reading
sizeof(u32) bytes hits __read_overflow2_field() in fortify_memcpy_chk().
Reading ret_code from (const u8 *)data + sizeof(struct pmic_glink_hdr) +
buf_len (or using separate v1/v2 structs) avoids the field-spanning read.

[ ... ]

> @@ -285,9 +283,16 @@ static void pmic_glink_ucsi_read_ack(struct pmic_gli=
nk_ucsi *ucsi, const void *d
>  	complete(&ucsi->read_ack);
>  }
> =20
> -static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, cons=
t void *data, int len)
> +static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, cons=
t void *data, size_t len)
>  {
> -	const struct ucsi_write_buf_resp_msg *resp =3D data;
> +	const struct ucsi_write_buf_resp_msg *resp;
> +
> +	if (len !=3D sizeof(*resp)) {
> +		dev_err_ratelimited(ucsi->dev, "Unexpected write ack struct size %zd\n=
", len);
> +		return;
> +	}

[Severity: Low]
Should both dev_err_ratelimited() calls in pmic_glink_ucsi_read_ack()
and pmic_glink_ucsi_write_ack() use %zu instead of %zd?

len is now an unsigned size_t, so %zd causes a signedness mismatch under
-Wformat-signedness and prints large values as negative numbers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D7
