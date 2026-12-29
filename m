Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548731;
	b=PvONnDe6G7gVBCawn3O7x/a3GiwMiP0VZS0koNEZvWOfGXEQ2LxAlVzu0GA8729NN8pA
	 D/d9a2b6hoTClJOsl3+mG9jenMZncMS2hID/6nNKvFcB2e3Eo4vHpN5te6Bd+yPUWDLtW
	 KN0FNzUUeTQk1EOEheNH3exB7qYwgY0WgNw5AjB1IrzoEdYKoo/tDL3RCB3kTKOnC/Arq
	 /TQ79DSLCg3luTSnoGpMG5VQpIjQUdN0PRYiDIzOxX6f7tOgVE6JG63/tvmJ/4/0pSrzj
	 qFncWdBgFQ0kjRj4vcPuJ62jkkhlzaOM/5eVyF7Ttxu1GQ8EAZnBgscuI7J15aqmZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t5SM+tLml6EvT1yIUkOxKmWJ/ECinHX7Ax+Bfxc7gfU=;
	b=HWFfRtelu+ueEEV1kpYuWvpb83uGPi2PG4NOIUKPB+wyv/8ndZcqcCo2l3wJzr4doD6T
	 O9gsxUQ2reonxLiDMg/pVKIcUV1wEJovXXufK6Z9Ro5PzYorxc7CfnpK+bqMdTx7FEPGk
	 BWULqshwQ1VMRyFcLuONmqDqiNIx9dKUWyYyIkljdeWvv/zC6kOb5TS5drLic/l1uD/Fr
	 ZREIC8VuR2tJeWQy6G4zKlBnbNSZiC85A7ky713YT1sa42juDkYp6KURr8TwwjWfC81W6
	 sluMsP0KqieH3diOJ81M3YnjMUBxemNvhc+jxFvP1+gDV14zu/DJjl2c9Sd4LiEmrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DYPXMKc9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612F9606A330
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 12:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612F9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DYPXMKc9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so38014935e9.1
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798548730; x=1799153530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5SM+tLml6EvT1yIUkOxKmWJ/ECinHX7Ax+Bfxc7gfU=;
        b=DYPXMKc9kz2dBPsJSGAYG24fGwno4uOGO4pr+pV7gp4nAq4LiXtDvtBWih4++5ZEpo
         w4bDMz6mLK11KgyJIvzd+FknXPAFtYuG9Ro6SLxMw95kHIahByLu3BZ6wi9uzNhUQrgG
         XHpfJZ0e0V8rKvaWGs2S1u5CoLM6qId/lxmqUxV1MN9YkzySEoKfzUkgGd/4sGTFPl4V
         fbkDflkhdLPBfXjnKY5sjJlZc2bJxdtQ5jzgw+fMLGFr98m6KFYd/L+It8/eIG8jySxi
         J5SI6CB6QPmkobve7eUSdHdTSc56tP4MD6bhoqtAElVWk7IVYAJ8GjTrMBueZA2Y5Rg2
         RBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548730; x=1799153530;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5SM+tLml6EvT1yIUkOxKmWJ/ECinHX7Ax+Bfxc7gfU=;
        b=csA27IIulUjlnORN5LShYr4LQ33KZamycA9DMogd3PRpvHeoAQcsQ8aN+ov09sk02N
         1yfdSfDhJlZ2q4q4AmnfqAzk3CO3sRVDE+S70d5LGvRKViGe55jaOsdXk56+AgT/uUkW
         oTb6nUNdOlgS/NMTtyjh8KnjZEdL2K7hkPRYsvw4H1h/8ayXFMS4sJBgSoCEaUUBolFY
         OQvm29IWmU10kmPQ7UDqaIARi1vj6SSV4F37zo61EMbtcCx9avVGsyexmdObkzlC818V
         rjs1C/LJtFJ9JUzIZuJdyU1IS8TM6yJHdfAnWiMvM6Mm+pTZ2CHC0q6XowiUT+8xOL34
         +Iog==
X-Forwarded-Encrypted: i=1; AL+hErFfF2lY10SQhW5dU2vXI+ebBMmYg5XcYFi94/2iNYzBccIxnYHs56VIM3so6+VV9IbHOvYGhCdy5ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBIMM3xQlFgAr2KMrDtyRYNAstW8o3JXnKd7PTlM4NnEhJKox4
	eqywMrDOaQoz5d3Xp5kyCMdm6ls/XAAzsNpSLcp0SxGWdbBleGNsKqfQTNIa4FyMeo8=
X-Gm-Gg: AZFdTZdA1NW5M/T9YohpvLW0VjN0e21iDhfIR8gHG/559b9Gu45uds8EmSsjCDI21zE
	O3XnHdmDFCW4E3cHyxBhCFn5IfAGdc+jy/+Y0CQM4wTCCieHnt0HcAsqfR2Iz85e1owY766QRUR
	WBRmXtrnfwXWZmVxsAGXr5xJy8H1vVfhBmC84v9vGOuf/erbxHzBIYvJpsBMgwMdmgH1UZfI1lt
	R6DPl8vcx5dVLYno2V7qAMS6hVy/s79cztIAu+lpGvCiatg1JgVP9zcX9U+pNnx7P/PsE00PWtC
	UbtFs4Jn0Goz/WCzWW5QNGMQ+KEiOAVST3q/V+7tsyKgKncWukdhsR1Fp+7nHFsuGADLoaduzMy
	GtOIIpCJBnc0fZ8ND+9bonJ/3wTc8Rmrk1SvH+/bAhI/9+VkuSE/mPJE2TIF8K4vAfEPpJGJBgm
	Igk92Xzf9si7xUp1AcVrtsvlz58yiMtTwZ1HlkBOY0Uk5/WmgtENR80WVybYS9k08RUgH1hhsUR
	oSZHnOzf9diYBarbHfq3tWnbYzSgpggSKJIcCqTNGzZXVREtDYD2RqQWFOpagiYNg26CwUjNxbi
	uEQjpsGMpnuI5N2Sr2RsdxEiN4iaYUISSOIV9t9IDA2ovuAHngfgvV4HuQ/X76aL
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr390246885e9.13.1798548729541;
        Tue, 29 Dec 2026 04:52:09 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm710061025e9.8.2026.12.29.04.52.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:52:09 -0800 (PST)
Message-ID: <3f0e7651-7067-487c-b775-52a2423ac9e9@linaro.org>
Date: Tue, 29 Dec 2026 12:52:08 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/5] usb: typec: qcom-pmic-typec: pdphy: turn the PHY
 off with RX
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
 <20261228084245.50421-5-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228084245.50421-5-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 28/12/2026 08:43, Vladislav Poplavskiy wrote:
> After a Hard Reset the PM8150B can miss the source capabilities and
> leave a Xiaomi Pad 6 at 5 V. The PHY raises neither msg-rx nor
> msg-rx-discarded.
> 
> The driver enables the PHY once at probe and keeps it running. The
> downstream driver closes and reopens it for every PD session.
> 
> Disable the PHY when TCPM turns RX off and enable it when TCPM turns RX
> on. TCPM turns RX off for a Hard Reset, so the next session starts with
> a fresh PHY. As a sink, TCPM enables RX again after a Soft Reset without
> turning it off first, so the PHY keeps running.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>   .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 58 ++++++++-----------
>   1 file changed, 25 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 07eedf2..69ab10c 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -124,7 +124,7 @@ err:
>   	dev_err(dev, "pd_reset_on error\n");
>   }
>   
> -static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
> +static int qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
>   {
>   	struct device *dev = pmic_typec_pdphy->dev;
>   	int ret;
> @@ -134,6 +134,8 @@ static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_
>   			   FRAME_FILTER_EN_SOP | FRAME_FILTER_EN_HARD_RESET);
>   	if (ret)
>   		dev_err(dev, "pd_reset_off error\n");
> +
> +	return ret;
>   }

This is a change which is sneaking in under the radar. Capturing and 
acting on the result code of qcom_pmic_typec_pdphy_reset_off() is != 
"turn the PHY off with RX"

>   static void qcom_pmic_typec_pdphy_sig_reset_work(struct work_struct *work)
> @@ -404,25 +406,6 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
>   	return IRQ_HANDLED;
>   }
>   
> -static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
> -{
> -	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
> -	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
> -	unsigned long flags;
> -	int ret;
> -
> -	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
> -
> -	ret = regmap_write(pmic_typec_pdphy->regmap,
> -			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, !on);
> -
> -	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
> -
> -	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
> -
> -	return ret;
> -}
> -
>   static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
>   					   enum typec_role power_role,
>   					   enum typec_data_role data_role)
> @@ -462,18 +445,18 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
>   	if (ret)
>   		goto done;
>   
> -	ret = regmap_write(pmic_typec_pdphy->regmap,
> -			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG, 0);
> +	ret = regmap_update_bits(pmic_typec_pdphy->regmap,
> +				 pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
> +				 CONTROL_ENABLE, CONTROL_ENABLE);
>   	if (ret)
>   		goto done;
>   
>   	ret = regmap_write(pmic_typec_pdphy->regmap,
> -			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
> -			   CONTROL_ENABLE);
> +			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, 0);
>   	if (ret)
>   		goto done;
>   
> -	qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
> +	ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
>   done:
>   	if (ret)
>   		dev_err(dev, "pdphy_enable fail %d\n", ret);
> @@ -493,17 +476,25 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
>   	return ret;
>   }
>   
> -static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
> +static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
>   {
> +	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
> +	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
> +	unsigned long flags;
>   	int ret;
>   
> -	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
> -	if (ret)
> -		goto done;
> +	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
> +
> +	/* TCPM can repeat "on" after a Soft Reset. That leaves the PHY running. */
> +	if (on)
> +		ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
> +	else
> +		ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
> +
> +	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
> +
> +	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
>   
> -	usleep_range(400, 500);
> -	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
> -done:
>   	return ret;
>   }
>   
> @@ -520,7 +511,8 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
>   
>   	pmic_typec_pdphy->tcpm_port = tcpm_port;
>   
> -	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
> +	/* set_pd_rx() enables the PHY for each PD session. */
> +	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
>   	if (ret)
>   		goto err_disable_vdd_pdhy;

This seems a bit suspicious to me but, I'll not comment further as I 
can't apply this to have a proper look.

0 tcpm-probe-fix % git show
commit ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7 (HEAD -> tcpm-probe-fix, 
usb-next/usb-testing, usb-next/usb-next, usb-next/usb-linus, 
usb-next/main, usb-next/HEAD)
Merge: 2f51b68ea3e15 60a37fefc2cf6
Author: Linus Torvalds <torvalds@linux-foundation.org>
Date:   Mon Dec 28 09:56:02 2026 -0800

141 tcpm-probe-fix % b4 am 
20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com
Looking up 
https://lore.kernel.org/all/20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com/
Analyzing 7 messages in the thread
Analyzing 21 code-review messages
Checking attestation on all messages, may take a moment...
---
   ✓ [PATCH v5 1/5] usb: typec: qcom-pmic-typec: keep the sink attached 
during Hard Reset
   ✓ [PATCH v5 2/5] usb: typec: qcom-pmic-typec: pdphy: fix the Hard 
Reset frame type
   ✓ [PATCH v5 3/5] usb: typec: qcom-pmic-typec: start the PD PHY before 
the port
   ✓ [PATCH v5 4/5] usb: typec: qcom-pmic-typec: pdphy: turn the PHY off 
with RX
   ✓ [PATCH v5 5/5] usb: typec: qcom-pmic-typec: support wakeup on 
attach and detach
   ---
   ✓ Signed: DKIM/gmail.com
---
Total patches: 5
---
Cover: 
./v5_20261228_vladislav_poplavskiy2004_usb_typec_qcom_pmic_typec_fix_hard_reset_recovery_and_support_w.cover
  Link: 
https://patch.msgid.link/20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com
        git am 
./v5_20261228_vladislav_poplavskiy2004_usb_typec_qcom_pmic_typec_fix_hard_reset_recovery_and_support_w.mbx
(venv)
deckard@sagittarius-a ~/Development/worktree/bod-media-committers
0 tcpm-probe-fix % git am --3way 
./v5_20261228_vladislav_poplavskiy2004_usb_typec_qcom_pmic_typec_fix_hard_reset_recovery_and_support_w.mbx
Applying: usb: typec: qcom-pmic-typec: keep the sink attached during 
Hard Reset
Applying: usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Applying: usb: typec: qcom-pmic-typec: start the PD PHY before the port
Applying: usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX
Applying: usb: typec: qcom-pmic-typec: support wakeup on attach and detach
error: sha1 information is lacking or useless 
(drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c).
error: could not build fake ancestor
Patch failed at 0005 usb: typec: qcom-pmic-typec: support wakeup on 
attach and detach
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am 
--abort".
hint: Disable this message with "git config set advice.mergeConflict false"
(venv)
>   

