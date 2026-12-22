Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797975169;
	b=3iNpg0xiFH35e0buSr0NlbYaUFMIRRnWWZa1hSF8BqERgP73i5quyvRenN86QRZbWjO2
	 +19z06j4Elxqiize9c+fZEbwVs4y8FzBYB1XTlCSOBq1IUzzmNn6fChMnLo+h6lhP8EWl
	 pn+5qXGF+R7nVyifFWUYQ9sxN2MGHW02+1ewRlgfrfYk3dD6Ttpz65wmjzv23ZUIMuaa/
	 TgyH/cffdraDQuWik421/JdL2k84C+kU+kYYHuZrbj/EO7HuBPfwoIBCwASbrGURDdv+S
	 gsY9UQMybjiSCVvheBGK+tU30KvPNFNNrKhmF1wbCRaI23H8Q1K59CcWPT/LAnPtZoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
	b=qCE3EcxYO26wghD7DBLz5uDEFtwHxCF+3nBR4CN4Y9XUeVzVgKaVSr4UYIHP9X1+yFVu
	 zHQUPh7XI2Wl1K7TDoFKy+dcrTGwT4/vXbxU56qztZrK4kWPrD+5lAkvHpdatCbuhigHo
	 gice65qH9TXtSvT9Eu3Zm1WKFTFcSYlDr0YU+jcXYl5HVSvinmQ/OJr5pctOoHQWtLqJV
	 xusuEkSxXptGAp36Xwjs2ChKcnu7tvBCA4AQt4jsYOJmS0NKr6Ep1hamDrv3L4qXjBzwY
	 D5EzXyVRpE2pDlzcgMOwBjwlv1ErFijs33h83Gx9JOPvxoyloGESGZycL6y+QUfhliw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utb7JOlv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C9606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 21:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300C9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utb7JOlv
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5848dfa446cso635886b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 13:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797975168; cv=none;
        d=google.com; s=arc-20260327;
        b=L6iXZ+m0ad26pJ/G3VUUjkefRvWEsYzp1+8orapTc8lFhcdUWIcDARYbpmDqOg6l5J
         ItVcFszqVBsayePN8nYR6X1LmDzXrZmcleO3mAsnankj7OVoFtHMHkMxiy8UtEjpLvtK
         OQ2ou1ooXKFkHE/vECpgOnaBPCqeyCSqfblQxwzDhjPORBaQAvPxdBasox+/2ON4zG1G
         ga89+JuwcxecS+Eng8TU4FppYhFYOihZGm/AEf3rYnLILuGnAS6RsS/nLxUORMfO8Kpr
         7BdV2BP13do1qMPI90DCYM28vK7GqXQuik2Ru3zYI7aqvQjgOB9shHqma0324IW7+fqQ
         Hc3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        fh=878QjloIJ6ax25SfY+P97eQiv6GHFLqoOGx8fyRWj4o=;
        b=fopszDfPjq0orCvGr8/CABSOP80Vt47XrL4v+X/ig6nUVcBuoBA2kTTLgg3S/iBt02
         ZPLz5sMumrqq8hUa4N25kEQ32WuyyP7oBdOlmC0nOE8vg0FzDUJIixC8H4bG4L+pvitl
         +QmbqkEYRkdHRsXfIqLyS7k7YLrau9PsWkOJE3HDdJHHSRZcL3jc6tESFut7ijsxuUC/
         l+PeROc8/4HjMj0+apCfW6AWSp4JUiA3VoTgRAzBWGqI8DbU5x3At3uVPSScYhoQdBVO
         9qnv7eQXW5asEXPj90rZh5PCTOGyFCsmFwE84XssGMawyYt5SVNmmyMLZUrGCNahsm7B
         vexw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975168; x=1798579968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        b=Utb7JOlvsvZnPBP/nhgmsdXRSwdpwJh8E17PShcefHDFCHa2nbtadQqVmcOa3DlB9X
         eAiuhJRUNO/r8fc+wD0KvSDwYRzwYNBJ5vyhTVw8qFsrCE6L0kZkqNW8bc2KttKIJTn1
         P/YygW/HLhGbgjp+xM9i+9Hkv6FJNEmuwvf0om91veIeyMYz1Rj2BC9FPSqyMEBxKCT0
         +hC8WQvro9icoDlMNuaRPzLt4BJEELdD8mtiRRJPG6KY6TU06Wia2Qn1PRM49lpu047o
         WuvJFlkM0K0JNQGypyc5knszDs2vJChaQVn6balp/ZUWYB0xObc/0/Joqb7yur3GYexZ
         Djuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975168; x=1798579968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3JPhWoaH7Z7PhfCWNPuwNymRkwKrTIEGQi2csAJv7rw=;
        b=xisLs/o63lPSuWFS1btyFo9G2QpZokObD9lu8rmLonYar8ACJI82TfRsv6a5a47ldd
         qNnvIHrveybQDQHUQIZNMWiau0nPcTunSHUAH3AgDjizVEXkZD+wH8RIa/vTrmfWzos/
         WA4ieAMVMkh3u6j+BLsectOpzE1/466fsp98Z+2wda+mMhVFv9VY1YYdD2a+vSBV0s0X
         /xI/G2q3nGkrTMhSRoJcDpY77Q6Z6d6Ey/CwlzQw8BFPWJn9TQewVD10vqVv0rLN26fi
         LDszs+86ZqFrRcBR2WKTnh5YbCR1DRuKUZHMqUCcMdJTUYJm9CuOib3Eybmoppnkth67
         X7Rw==
X-Forwarded-Encrypted: i=1; AL+hErFJ7+jAWLIf/1/8pH0ltnd0vXMdoNnJaKCrjke4r45OzueIv+fXyFP8VwlA7EMIGSddgILuYPh3P/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa5qOIGy2GXxe8GElwZ7Iw8gDCy9lnVBTmqsYIRSmewJtffkLg
	pX6IdVasXIihzNwPQwmUmbBQcMzflQpYZVXmEi5ua8S9P5c6FTyrR61rP6nvu94CeNlqzczHMAG
	vHQxd9nL192G89Og8iWMfWB+UwBuyy3NNSZ7PT/YO
X-Gm-Gg: AZFdTZeh3YmxCmTcnMTHEyY3cJa35+c3+u2CtGwjbRZIGQBo5hrwI3fHVqVax5fwZUu
	f4dO1iFIixk15x0cQVuFsirdVl7pwm24xl+T1J2v2J2DayVQ8/WgMXJfWCt4X67/FGMpz7+RsK4
	X+eOmOuqDPWg0/3OjmshleUzDqelLR5NHmctsmJ3IQWuxbQMgZ+ntVS75LRcFeUujenaeQ6yPVJ
	kdyG0EfT1WFMfWIa5EP+j0S3rGn+8w55lQ+mkPwpyoOlP6AeLUna6XCOIe8Ogkb3qN6RO8BqMsa
	5QkxvlG8JYohsKlOS9Gs7ddOiA8nsZ949DDPLH5jUNKorEIFejVmTQNjtJlTzjS0GJwzPlTFeap
	GEUl2SeINUob8h+qtS9nQzmN4+UH+l85lV/3gshscaZQmZTUL3wHCLz8q0zu5Em5tqIiSIQVMou
	ZRMUg8mcwpb1AtQ6OQ88I2ytdyW7fFKFSh
X-Received: by 2002:a05:6808:6603:b0:587:a8d9:c7c9 with SMTP id
 5614622812f47-5899dfc122amr3123496b6e.67.1797975167625; Tue, 22 Dec 2026
 13:32:47 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
In-Reply-To: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
From: RD Babiera <rdbabiera@google.com>
Date: Tue, 22 Dec 2026 13:32:36 -0800
X-Gm-Features: Aa3M54ptHSyLdDFGBG3v7tiycd_miZtho4KunAv6iYmdCjvsNZM6wK-_sA0dzxY
Message-ID: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: fix the SVID used to resume Discover Modes
To: Zhang Hewei <memoriaru@foxmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	badhri@google.com, gregkh@linuxfoundation.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zhang,

Thanks for submitting the patch. I have one style nit here:

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Zhang Hewei <memoriaru@foxmail.com>=
 wrote:
> @@ -7401,7 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_=
work *work)
>         case VDM_DISCOVERY_PARTNER_MODES:
>                 /* Not all modes have been discovered yet */
>                 if (modep->svid_index < modep->nsvids) {
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> +                       u16 svid =3D modep->svids[modep->svid_index];
> +
> +                       msg[0] =3D VDO(svid, 1, svdm_version,
>                                      CMD_DISCOVER_MODES);

The entire statement now fits on one line:

msg[0] =3D VDO(svid, 1, svdm_version, CMD_DISCOVER_MODES);

>                 } else if (tcpm_can_communicate_sop_prime(port) && tcpm_c=
able_vdm_supported(port)) {
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
> @@ -7434,9 +7436,11 @@ static void tcpm_vdm_discovery_work(struct kthread=
_work *work)
>          */
>         case VDM_DISCOVERY_CABLE_MODES:
>                 if (modep_prime->svid_index < modep_prime->nsvids) {
> +                       u16 svid =3D modep_prime->svids[modep_prime->svid=
_index];
> +
>                         tx_sop_type =3D TCPC_TX_SOP_PRIME;
>                         svdm_version =3D typec_get_cable_svdm_version(typ=
ec);
> -                       msg[0] =3D VDO(modep_prime->svids[modep->svid_ind=
ex], 1, svdm_version,
> +                       msg[0] =3D VDO(svid, 1, svdm_version,
>                                      CMD_DISCOVER_MODES);

Here as well.

>                 } else {
>                         goto unlock;
> --
> 2.39.5 (Apple Git-154)
>

Best,
RD
