Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990948;
	b=zcv5Z9mzEk7JCAh0rRnId6O+xPFiOs5cBkp1fEVSAHiOIA7m1Z9klegQeQk7DP0IKuNj
	 eSV+tM7DCbrpSWso7mWfGH6SYzj+jUCpIZ64sXPL06mVKe7jFeqoTR+pA+3bMw/vggRZ/
	 mFmtsHb2H1m4YtfdvdZGTQ7wwoxhc4P6K4OIHIsbTR4AyMOZgUcrCf98St2iuoFelyvK8
	 5/+saCnMbIWF1+UM748uNq+YOCxbdhA9I5ECmPoV3Jy76DoyzaBrBzDdd1T6Ota9i1esU
	 Klw5U4qHg7o2pJ3i4eXXWGMY1ujO75yiud/7Q09fYiC4FXy1fnqosHAOvgrsy2UoXDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p86WGPiC3XGU2W2o2Mt3nTsusg3qYX+BKCZmlFj/46Q=;
	b=ujZ4XaWrPr9b+5uea89nJlmug4JCEXIiH9fYdNJ2zeN24pOVszNl+svqro+dIrvo1K8T
	 x7EDUCev/LSWHsa+CiWyqdZatZFbIer3YNVQAROQ5UlWahEz+th6v2Nrr88OKBVjNN3q2
	 7GPMIyTbUIfeUV9l11BY7pkMrSoRt0B14EUXiUfWpUonb1zkgLYyIJ+/WCF8k4DDyso5b
	 sr/vW0vmpi4rKTcmNk/wBwW7oBay9B375nHDNEzQPn3wP0v5b3mNWQv9cftWf8okiz/ds
	 HAZ4MJFY6zG5JdXS6dzgy+wICAVnUavbQz2/X8HW2P1MNi7thl3FTpnfTvdvLnCrZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="El7/EIbS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482B9606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El7/EIbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62901F0093B;
	Fri, 11 Dec 2026 12:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990947;
	bh=p86WGPiC3XGU2W2o2Mt3nTsusg3qYX+BKCZmlFj/46Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=El7/EIbSG0XIl+80VSofg/gkSEXM/jDbrlscTttplh2tXo9LxZfPpZSbS1bhunLeN
	 +g/mcHCe9Gq8sf34BqeGPjM60bunS3A50twagTTyJ2N+10MDazFtEBj1d8Z7EKJlDr
	 TY7QP+335l93s+VLk+gpHFh/StsFUGn5DDd1QPxexEoi8Fr1jO7hqJrLDgD4ZURnNp
	 dl173JAA8STQtcwE4o9y9qPVjIK2a/u722YLSmtLt+YSlghaRi07mDCnUuoBZm1So8
	 DR0rvghpN7Nr1u2dfcqADPyc4L2lXsx3BKCzYmh8NZae65i08I5nJPLvucvUWvfzT4
	 034BIDn1p6S5Q==
Message-ID: <sashiko-outbox-263344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: configfs: fix length of ext_prop data
 written before the type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211115636.3076-1-dennylin0707@gmail.com>
References: <20261211115636.3076-1-dennylin0707@gmail.com>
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
Date: Fri, 11 Dec 2026 12:09:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: ext_prop_type_store() omits desc->ext_prop_len
  update
--

commit fff3344504c7c33c3051b74115968c330815ae69
Author: Hungyu Lin <dennylin0707@gmail.com>

usb: gadget: configfs: fix length of ext_prop data written before the type

This commit updates ext_prop_type_store() to convert ext_prop->data_len
to its UTF-16 byte length when an extended property with existing data
transitions from USB_EXT_PROP_RESERVED to a Unicode type.

> diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
> index 97192de3daf85..68c49a72e57fc 100644
> --- a/drivers/usb/gadget/configfs.c
> +++ b/drivers/usb/gadget/configfs.c
> @@ -1318,6 +1318,9 @@ static ssize_t ext_prop_type_store(struct config_it=
em *item,
>  	    ext_prop->type =3D=3D USB_EXT_PROP_BE32) &&
>  	    ext_prop_type_is_unicode(type))
>  		ext_prop->data_len <<=3D 1;
> +	else if (ext_prop->type =3D=3D USB_EXT_PROP_RESERVED && ext_prop->data =
&&
> +		 ext_prop_type_is_unicode(type))
> +		ext_prop->data_len =3D (ext_prop->data_len << 1) + 2;

[Severity: High]
Does this need to update desc->ext_prop_len along with ext_prop->data_len?

ext_prop_data_store() and ext_prop_drop() track desc->ext_prop_len
incrementally.  Leaving it at the unconverted length makes len_ext_prop()
advertise a too-small dwLength in composite_setup(), so the host still gets
a truncated descriptor when it requests dwLength bytes.

Later removing the property in ext_prop_drop() or overwriting it in
ext_prop_data_store() subtracts the expanded ext_prop->data_len and drives
desc->ext_prop_len negative, causing subsequent len_ext_prop() calls to
advertise a wrapped 32-bit length.

Subtracting ext_prop->data_len from desc->ext_prop_len before the if/else
chain and adding the updated value back afterward would keep it in sync for
both this case and the adjacent branches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211115636.3076=
-1-dennylin0707@gmail.com?part=3D1
