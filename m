Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065602;
	b=Tm3ZFqe8vvNpH15W790oH5yRqGHkn9C+GQfkb67OlH0zaneewEK5b7axkVwCtUbZpGqH
	 HWqAuGoy2oCdtGi9FEkiVTOqXSgCeKs0dr12rWxmMfKYJWuks/NzWDeI3ZZ5UaFsD7D8b
	 ack2Hy1OF/ck1+JM2M078Ckppd+TS/XvxGWW1mDdAlFSvocLcfuI1BGxu+jJ6pWf6K/CL
	 3ZOW22hQNrxMvuXcltIxP7XUmVdEgWKU+3mo4V/T7jLRrg3fytLDWkB7wo+OSyhPBIf5d
	 jNkT7KO3JPOEx7DudIDNRsR6CriImL7ZyNTG5LnVAsdZ0xcHusLfGe05yvrjyOudSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065602;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f8B0Ghizt7QHNmduZvy+NglxYMoIpjPkvktDZEfeFJU=;
	b=KqV4mo+cUKpae/yXTkEHkWj5OKCLMR0XC67K4qFSAMgQP42fDQOBLrrH366+slm4Yp67
	 KAnWwZ6Lresu6+/cJKkOEXf4p702UZjnJO26mbH2JPIck9SJLYubPwfB05u6kKD33PgnP
	 eWod/NkYfqOwqRx2WMsLZmHZv2ocxRZ6QI09RNUKinkhKx+WDeiLRu5s/zGkioo9CFxtD
	 z3A/Q7tMo+7zmupaxBqh6YZdR1XYkHBFU9glHYeOF3z0yoMxdAydpIvsMF95efsQ6y4lB
	 yD/ARMalXP32FxtHFa/U01tphktFjdZJ+TeEBt+if9DDtf3mpN/azvacZxjhJ7n/mog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDYmIY3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72987606A682;
	Sat, 12 Dec 2026 08:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDYmIY3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A0C1F01564;
	Sat, 12 Dec 2026 08:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065602;
	bh=f8B0Ghizt7QHNmduZvy+NglxYMoIpjPkvktDZEfeFJU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CDYmIY3IJCXInTeL+2crH+Ti7x5E/wIySmKIEzyV306t1BnSvIDPE5gjEztju/et9
	 lV93a2uTXYJZ2J1uxTgf1ZOoBVh8Nxbzak8E32KY+/DGTAgvIW8Sbybz84B9xhCixl
	 +DiTRPpOskceXuQTjtD/az8ImbRJjnZiUbJhb87uU804f1Dbs4kgduFKtO5V+1vObg
	 bDDHJgKWKEgGT+9DKjIES2UKPOf9orj3fyhtcEHO1jVIEz5LtNBH+0E3KJcjTTPRBN
	 k+GUJeH7+uyf58vh0jm0frilf5NdvT+DZu+dkHgaYnmyq0m2lDualsnQ8yn8RqPurK
	 zBVSSV2tg7Uug==
Subject: Re: [PATCH net-next v11 02/12] r8152: add rtl8157_unload() for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:21 +0000
Message-ID: <179706560108.3148.7878812709431320100@kernel.org>
In-Reply-To: <20261208072343.2411-3-nic_swsd@realtek.com>
References: <20261208072343.2411-3-nic_swsd@realtek.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "r8152: add rtl8157_unload() for RTL8157
  and RTL8159" has two Fixes: tags, so it is headed for stable.

--

r8152: add rtl8157_unload() for RTL8157 and RTL8159

This commit adds rtl8157_unload() for RTL8157 and RTL8159. The new
function calls r8157_power_cut_en() where rtl8153_unload() called
r8153_power_cut_en(). It also moves the Interrupt Mitigation disable,
which rtl8153_unload() gated on RTL_VER_16, into the new function and
runs it unconditionally.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d00cc911ae135..bb4106f238a3a 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -9711,6 +9706,16 @@ static void rtl8153b_unload(struct r8152 *tp)
>  	r8153b_power_cut_en(tp, false);
>  }
>  
> +static void rtl8157_unload(struct r8152 *tp)
> +{
> +	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
> +		return;
> +
> +	r8157_power_cut_en(tp, false);

[Severity: Low]
This isn't a bug, but this patch has two Fixes: tags and will likely go
to stable. Could the commit message say what goes wrong on RTL8157 and
RTL8159 with the old rtl8153_unload()? The only reason it gives is:

  "Per the datasheet they need r8157_power_cut_en(), which r8156_init()
   already calls for them."

The switch also changes which bits are cleared on unload. Before this
patch, rtl8153_unload() called r8153_power_cut_en(tp, false), which does:

	ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT,
			  PWR_EN | PHASE2_EN);
	ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_MISC_0, PCUT_STATUS);

With this patch, rtl8157_unload() calls r8157_power_cut_en(tp, false),
which does:

	ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT, PWR_EN);
	ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_MISC_0, PCUT_STATUS);
	ocp_byte_clr_bits(tp, MCU_TYPE_USB, USB_MISC_2, BIT(1));

So on unbind or module removal, PHASE2_EN is no longer cleared, and
USB_MISC_2 BIT(1) is now cleared. The commit message mentions neither
change.

Could the message describe these register changes? Could it also name
any user-visible symptom this fixes, for example a failure after
unbind and rebind? That would help stable maintainers tell whether this
fixes a real failure or only matches the datasheet.

> +	ocp_byte_clr_bits(tp, MCU_TYPE_USB, 0xcf04,
> +			  BIT(0) | BIT(1) | BIT(2) | BIT(7));
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
