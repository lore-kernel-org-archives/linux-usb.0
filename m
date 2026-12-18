Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552468;
	b=OPhNUd3C+2eTPMiXV3Id58Xy3wQWebBRAEBB8Dt7+ocJx4C+J2DTUeYjK3lmtJWA3a6U
	 SdimmUZXFIdF5GwHh3IrPF6Lc69ebNfmrHkbaDjpGwVV6qF9D+O5GUO9XTmbmNan3LEWa
	 2ogGBg4RIrr1jTBeBt3vXs0C0j61brdhhyrD4XU0ojiykU5gojBI/BBmsFZSIkedkD8M1
	 dsPNr1qyzx+gAORLXS8c0dZDEWmn1cscPQsqZmxiTf+8O6t6mBG2h65FLAv+drMXtLblR
	 I5NTkhZjv6y+G4cDZCd87lI/9+MRdxkT6Nalj47wKcKGm9vSlHJIo4kL7wHTM8bl2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
	b=Jt36Z1g47hsW6yhDH+ZFhijZWjzqQhr0kHOpuPdoPEoq8BN5jobjfTi2+NRLirqGaWwc
	 YLxC/45vCYMCLqjNxYjDRkKMQObq0AMM9r453IQui5gmVoDv3PFoZea/ds99hRmZhrKMq
	 QuBf+lfahqLTeolVzB7HA66PT0Qv12VD7lAfXqr9sTZOjjWdSTdq0MwCyXiO3D9WuWm19
	 tQn2BhI7XPWG9Inj4ljj6kWbe8ZZ7fiQUxcmxPhdrx7mwb9ZteyBZ5M+WbNFCAaZ/mUta
	 dmzWRw+7WzYO1e8jC95yBQtdM3EzTdUwpRz9Zwe9gOpfqfb0Cuj5Ir2nX4UmbE4Upwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSJlhVe6;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF484606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 00:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF484606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSJlhVe6
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so729555f8f.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 16:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552465; x=1798157265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
        b=xSJlhVe6YimFB+EGbqHn7pw3MG1TcrlG/yGjq211/KP2Z7fUxX/j8itQ3avwuaVXXc
         CzSxsccbPEC+Xb6L0DZ//cB6hlDX/2eeSFmMVV/0cCGUEQDZcil0rFVLgjbWFNNyLV9V
         nI37mDkfoqCuMTFf3rV+aXLkfF0kzTnaZ5pUqkwxVfk6TahUQuja3UYcgNozsvICyK6s
         eYXVQNwcyo34jBG43LiWHQ3gE8DZ6cWeAkQf72/yY/zBlqeGKqEdqqroW6R9v7wnchVq
         Nt5dmq3NJV+0e58ZkODmF2RYAkzA7pTXDzhsWmtRC1SwBofZo+PGx42poGOMtpP35jUY
         S/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552465; x=1798157265;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3Nd2w5Lip8EcROY51cu7HNVjb4rN1TXcq13dS1Hlfg=;
        b=Ku13U28zAS2slaOt56puYA6yAyvio+rZAncEVcJf4eW6ey3h2oxJTZ8qpTMlQOP4e8
         /hQnXqE/7eWtryekjBQCNOIIrxN8JDaH4YYihU2cb1Jf2FyPCeumSrR6aHkIK0ACu6YS
         Iqmsy8X1ua1L+eSKMXnmp14SuKxwdBF+pZ7nv7V156uSoAf1sMIA12pajwpY9zNa5p+6
         DsU0BdpiNBzbiEiBJHseqW7VPxm3zVsvQwu3X1ShGySteI2wdXVG784q1JRk/scNae9E
         3V54IdaiWThPyLov/0+WBiH5KdcwnZdjANyxIcNRZLh/mPaAPng/oJY67TFt/AurbWAb
         /wUQ==
X-Forwarded-Encrypted: i=1; AL+hErEJYSue+S7LEU7UzIGWedHyp9b5RJGNkdK8sMWJYOb+uSxhiKPwM4BsFFGFUGLmR/Ts8/7u6E4Qxqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTzHnL65TuFp+nLAKb4KMoBN0PeeD50E+7bUvEYjKldu3QlTvs
	1Xybb6+v2TLlkU/xkUlLfWE6g74EGaB5XMVUx/cEO4dPDPq/h/wIpP1B+JC8YRjCHFk=
X-Gm-Gg: AZFdTZcurKs8LG3MswKLGPlYxqa9O6tUV8/NNuWdaRXUDNMBMgMifCSwxdxAVko16tQ
	4stnVh6JL7rJmVZwODr6A/CQrCZ1miTWyVMTc7gxiL9txYsttuHxTWteiZIrgs/jd7AB7F0Ls64
	xA3G2bQotkuanCtW68SJPzI6S0ZGm9oei+YcawciNpdeM+kyKE8dO7KMm6C0dlqoDO7zKGTybse
	zpIi/YmJKnq9V7AMNG8JjNZXtGouJmP3eoy0tgqWSLNVGc7jClwy1GzpwqdWsUYQTg358ts6zj5
	+z4mpQq+v5JuYvMe202LfWSRn8lE10NvJrfmd6P4n2vuSyi1JQ4BsR7/uLt2VFoRZyxJjTHNaT5
	ForKWrst3bzD12cWl/iGSmZVN12PLATDM+R6dybEGrvFQVeHqlUZzHNF1SdQrx9ECH5VrSK4wCZ
	M4rocrewNelC2TIFq6f2w+fWA/wDxQJTqhuRiXMqJHDHjfD9vsMFoCW8BWfsX0sYUSeeSwnceD1
	S5o74kZFmi8j2LcimHTB6dDclkxsDeIlP5QIAIMyjildZThMqInhp8tPjt8AzMfuK2s80fz+XLt
	2wYAcFNbNwfpy5wny8ANk9Fy50xf1jX4yGGjaBcwr71dtmlLe1Kog1BMn3k21JOs
X-Received: by 2002:a05:6000:4518:b0:492:820d:1e with SMTP id ffacd0b85a97d-4ec1e7ff0d3mr4194927f8f.11.1797552465173;
        Thu, 17 Dec 2026 16:07:45 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm15034604f8f.43.2026.12.17.16.07.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:07:43 -0800 (PST)
Message-ID: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
Date: Fri, 18 Dec 2026 00:07:42 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 11:58, Vladislav Poplavskiy wrote:
> On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
> hub. Before CC debounce completes, the PM8150B can report zero in
> SNK_STATUS, which the driver interprets as default Rp.

This statement doesn't make sense - while debouncing_cc == true we 
report -EBUSY.

=>

Debounce did complete but hardware has other ideas about that.

Does the unpatched driver show

"unexpected snk status 00"

> CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
> check the PMIC's attach state and report open only if it indicates a
> disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
> Changes since v1:
> - Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
>    when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.
> 
> I tried handling or-rid-detect-change. With no cable attached it
> fired about every 35 ms. Masking state machine changes stopped that,
> but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
> The PMIC reported debounce done with SNK_STATUS zero about 130 ms
> before the PMIC reported Rd on cc-state-change. I kept the existing
> IRQs.
> 
> I tested this with the Hard Reset and wakeup series on the Xiaomi
> Pad 6. The hub worked at boot and on three replugs covering both
> orientations. On all four unplugs, register 0x1509 read 0x01 and
> TCPM detached. After a sink-initiated Hard Reset, VBUS returned
> after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
> tests took the new -EBUSY path.
> 
> v1: https://lore.kernel.org/r/20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com
> 
>   drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> index d433fc3e7e56..ea2376e68154 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
> @@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
>   	if (!attached)
>   		goto done;
>   
> +	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
> +		/* CC_ATTACHED can still be set after unplug. */
> +		ret = regmap_read(pmic_typec_port->regmap,
> +				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
> +				  &val);
> +		if (ret)
> +			return ret;
> +		if (val & TYPEC_ATTACH_DETACH_STATE)
> +			return -EBUSY;
> +
> +		goto done;
> +	}
> +

What I don't think is right or trust is having two methods of 
determining the debounce state.

>   	if (misc & SNK_SRC_MODE) {
>   		ret = regmap_read(pmic_typec_port->regmap,
>   				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,

Do you have a protocol analyser ?

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c 
b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d3523435f3e01..7ff684cd49fb9 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -2,7 +2,7 @@
  /*
   * Copyright (c) 2023, Linaro Ltd. All rights reserved.
   */
-
+#define DEBUG
  #include <linux/delay.h>
  #include <linux/err.h>
  #include <linux/interrupt.h>
@@ -232,6 +232,42 @@ static void qcom_pmic_typec_port_cc_debounce(struct 
work_struct *work)
         dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
  }

+static void dump_status(const char *pfx, struct pmic_typec_port 
*pmic_typec_port)
+{
+       u32 misc_stat, snk_stat, src_stat;
+       u32 state_machine_stat, sm_stat;
+       u32 legacy_cable_stat, typec_u_usb_stat;
+
+       int ret;
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SNK_STATUS_REG,
+                   &snk_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
+                   &src_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+                   &state_machine_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_SM_STATUS_REG,
+                   &sm_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + TYPEC_MISC_STATUS_REG,
+                   &legacy_cable_stat);
+
+       regmap_read(pmic_typec_port->regmap,
+                   pmic_typec_port->base + LEGACY_CABLE_STATUS_REG,
+                   &typec_u_usb_stat);
+
+       dev_dbg(pmic_typec_port->dev, "%s snk %08x src %08x machine %08x 
sm %08x cable %08x typec_usb %08x\n",
+               pfx, snk_stat, src_stat, state_machine_stat, sm_stat, 
legacy_cable_stat, typec_u_usb_stat);
+}
+
  static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
  {
         struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -264,11 +300,15 @@ static irqreturn_t pmic_typec_port_isr(int irq, 
void *dev_id)
  done:
         spin_unlock_irqrestore(&pmic_typec_port->lock, flags);

-       if (vbus_change)
+       if (vbus_change) {
+               dump_status("vbus", pmic_typec_port);
                 tcpm_vbus_change(pmic_typec_port->tcpm_port);
+       }

-       if (cc_change)
+       if (cc_change) {
+               dump_status("cc_change", pmic_typec_port);
                 tcpm_cc_change(pmic_typec_port->tcpm_port);
+       }

         return IRQ_HANDLED;
  }

---
bod
