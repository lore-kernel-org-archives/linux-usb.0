Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801577;
	b=YgEUr0qIdUOA57PqWXWjKxsP6N62ANGV7z+bJliwJxnuKSOsAQzduQBEdjMihKJV6xVM
	 h9Slg1hjSa7P6HXt5JcAyVaoUBPH6dcsZLBrWtCqD/BWZMbkcLmVBk+hJwbGMzlmaqDfF
	 9scxIXdh6k+fG6HVIJqWQSHPLMLfQIsY6LyvrZu7HA7HyNoT95kQIaN+YDbPNYGnyfHdl
	 Kk6IcZnhmVcCkqhGT1Rj51Hk94z7Cy/dMgwR7CoUsCkh13hueNwROoojaSudRCaR3dG81
	 OrkpQ2iRjiwH5mwC5adCrHPfjqln5YDFAM7eUhEchkm/d4iIeEqfSkMpUimzqxljvdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SMtTu/os1Plr+Pi1R34CYPBwGuhELlb4Fa+rZA1fga8=;
	b=Rmf6hV/zOTE0TcLwtlhDXEZOtyLP1+74UzL/s/YjPYs41yWYimbMaxf6K5MtA0d0kqv0
	 hJeNTz4X8ThXS8w/yA3N54Jd8PABb3bmRucW0jbQuFGtrbcel/2vJ6qIhDn5eA8oDp1Cy
	 kNO57NxOQlnCGNY9BiNf5L1K7CpE9os98hPauzKmfaMRPNr26z4LeUifjHGoGEmRYFZgf
	 li7mCtlKMO5f9rLF9kzs60eELiDueC54ZzbE1rtyqccno8aIQUrvmqfOaknK3AqGphtVo
	 xvEi750+oLZOwqS+NQWI6AJ24k3yekvOKIVxpM8QEISawVLwOGe+hfagQ4hEyU5l2kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPTzbCUb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4A5606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPTzbCUb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386d1859e1cso599820eec.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796801576; cv=none;
        d=google.com; s=arc-20260327;
        b=n9dwAHz89Wo23aMeQjg40iKbaI2qrHplp7xTpFH2qU0djPDBH/R/HtCQIjoTyancCt
         ucQb+gk4k3I38FLFNVNHHoFn2fJJ4Ws1k/QUF4uj+BrdpVXNpJMjQ5460Js8ngDBaH3C
         TzSaVjdmDtgFkRpzqEBfOucQ7vDyLerwaFzjCAneP2BKhgSiRGb7I8MPryLHnvYaRjch
         ffsIvIRRtWYbMVA0kbV5E+DOoPhmYvGKwu9ywhh1Yxl59g/MKsbSqDj3lFM3aJ+tMS9v
         V4oxbl56ja7uzZgnZNdt8RHsHXOEu/ih6aCcxNKoi372VMZp6amA/3y+EjbBvYyXmbWj
         GiHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SMtTu/os1Plr+Pi1R34CYPBwGuhELlb4Fa+rZA1fga8=;
        fh=wrS0zlbuDdhhUoi/dVYmGAPPmq8iJ2zELuCR60U//Ew=;
        b=JFqFLI+iIoIeERRhiLb6ebrQvlzzwauqKfewD5PMt/QH0KSET0GjaTU0MPBt5pWvuT
         rXndzkrDfS38k1aBfk5A1GMNSIXreXhp2sYzErekIvfsuAPwakHrBKsCdjSlz5RD4Lzw
         p1DlvmYbkIAeSS1aYbT5Icl9ZXugBqcrKk0oaTD7wOVHJdWVA8zxjOxnCP4kQ4b+K6EH
         w9vdkYGYVHrxC09MYEC1zoWSfe2b7W9m2e0rMTpr5gqNFVriyrtEeZZWF3T2ezyg1eJI
         9zBPhhDkOtClBMCsrb9GKlBlTbREzOYBrgMIUWGRFBcGfnfpzSjdJDGrSUdywcBnTSwB
         gc6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801576; x=1797406376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SMtTu/os1Plr+Pi1R34CYPBwGuhELlb4Fa+rZA1fga8=;
        b=YPTzbCUbXzg1MJ71+yhXkaROOkWm86aP2QwhdZ/757lXjZh6sMVy53iSlKZmZpiEL0
         DCvztQ6oV8csAC8ubmTPn2rQaduZW7Wdzc2UIRcv+QUjkUu698VnqQJgRlYQ7M7gwVZ+
         tOhIESDm5v+L+fy+wKwrnkWQsYJ6r1Drr/c9LK87UTf7vrlr+7QDTomGlpaBuIe0CvXy
         ZZavgqnHKSQWbXt2z2Qjx50rNZcPbz0oLOFw5hAenMGOb1uKbcoZK+3t5KJ9/hGe52N+
         x83BjHYBjNkCi/RIKLGpytzXtUxvYApMVN1D3lGFGxfTNUpB9v/2H2THan7cYHMNLCVd
         oGPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801576; x=1797406376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMtTu/os1Plr+Pi1R34CYPBwGuhELlb4Fa+rZA1fga8=;
        b=LKBfl67yFLrb0IxJ6cJUGRBD5e9wY/OZjRjvshrrgivld18dnePQKB+eC3aXm0JFOv
         8id6wtMcfEn+q9N/IKxHSoMguc2N1heA/duJcDEei4L8pQaeOPz8+plHZ+qCAE2NDSLm
         qNOdhbjhCVJ+erKTQKY4+Izq3Ipe3GEL/pZh2UV+zrMOrOmg8OrHUqX6LRD5QFHAaPKZ
         PQwMzLEIltjO2hqlNq4lq/eNuVxP9sAzIsSZ2yu3yp/CKYBNbhjPIy0uEVx4GlgviXDD
         KBT10AmQpmletEAb0gYKnehYPFysxRjDT6x2BNwTGC76/TubaLYwmEVOGJTsinI3zm8m
         lYlA==
X-Forwarded-Encrypted: i=1; AL+hErEUD37wUa3QHXpn+tfyDPqCHJEzEOcGD42e4yuq6TrOvQQyAJ+ECDEQWckonbiSNeKrzRGduQMpldg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRGcN1bU4v5aUalfMP0HJvQNC5+MROCQH1OMgSWauhA184KOMy
	gSDPuHn1BOGqORdeLGwB8rXknCZU2IbzHrfPnPzDYQ45NIiSEppgjEhkFiW4G5sl5aBogyMuxWU
	YYAzidHF5JeJbcb/ppM9/xr3eEGzxy+SJqI6NoqE=
X-Gm-Gg: AZFdTZc8iyAgzM0xEh0TohUBuf5ImuHuaQbK/MZLWLOFodx00a6EG22BH+nhd94Cie3
	/B7g6URLXIjxFy0UJLwN/W311My/Ig4ankTEZ9ia3+Pd9k77ocNZt/GbznBgep6x7/tzQMu9MZH
	ONL14hsglH8duM2oob0zgAG0iYtAklS7HYSGmGJNx5Sd2Jb6m6LXctkYQJJ4YT2/KVnn+i5fK2t
	wLMpGOZKcAUQGsAGN2nipIh72rNEfGIcLRf9JwPAPTQ6mzgNYnXJtQcPbmXiirRU35cCtfH2go6
	3G9mMlaIA/G0o6vcOlJvbFui0inHrn1ONYG35W2wJcqGMAa5ZF1UlHtljei3U2oOK2efXxX3BV0
	OFoxy5rNgU3h4BEqZiKVQsmA4MBAiCf/LipP/SQ==
X-Received: by 2002:a05:693c:40da:b0:381:761b:f335 with SMTP id
 5a478bee46e88-389bc35a914mr1935823eec.6.1796801575618; Tue, 08 Dec 2026
 23:32:55 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
In-Reply-To: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
Date: Wed, 9 Dec 2026 15:32:44 +0800
X-Gm-Features: Aa3M54oPROfqRRSbbiYRuMBi5Iz2F2yd-D-xDRN5_Rejq0SzA_zRuFStb4a7VH4
Message-ID: <CAHyv5+=xHmnPDB2_zVMB5kS6HUeMgKn7LSsAFoyyJMTb_tWF5w@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft connect
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

There is a slight issue with the format of this email. I have CC'd
myself, and I will withdraw it and resubmit it

Stephen Eta Zhou <stephen.eta.zhou@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=889=E6=97=A5=E5=91=A8=E4=B8=89 15:27=E5=86=99=E9=81=93=EF=BC=9A
>
> Occasionally, EP0 initialization may fail, but the subsequent process doe=
s
> not check whether the EP0 OUT and EP0 IN endpoints are actually enabled i=
n
> the DALEPENA register.  As a result, the DWC3 controller may still enter
> the running state even though EP0 is not properly enabled, preventing the
> host from completing USB enumeration.  In some cases, retrying the soft
> connect can successfully initialize the endpoints.
>
> This change adds an error check to abort the process and return the error
> to the upper layer if EP0 initialization fails, allowing the upper layer
> to take further recovery measures.
>
> Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
> ---
>  drivers/usb/dwc3/gadget.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index c7d82a2550f5..1d2df8808c80 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -2843,7 +2843,16 @@ static int dwc3_gadget_soft_connect(struct dwc3 *d=
wc)
>                 return ret;
>
>         dwc3_event_buffers_setup(dwc);
> -       __dwc3_gadget_start(dwc);
> +
> +       /*
> +        * The controller can leave the halted state with EP0 still disab=
led.
> +        * Propagate the setup error before setting Run/Stop, as the host
> +        * cannot enumerate the device without EP0.
> +        */
> +       ret =3D __dwc3_gadget_start(dwc);
> +       if (ret)
> +               return ret;
> +
>         return dwc3_gadget_run_stop(dwc, true);
>  }
>
>
> ---
> base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
> change-id: 20261209-codex-dwc3-soft-connect-be4ae053e121
>
> Best regards,
> --
> Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
>
