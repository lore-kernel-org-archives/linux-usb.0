Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412973;
	b=L0jgfO0Kr3CPLLk1uIgrpmZBIzTPoSyclMwSrQFn1W8BPcjc8w3zr4NzlRnQq6lL6mDe
	 mEKlE97GWPgsH47Z9yYisNx8hplafOABydwGHziL61yUUlH6oj6wSqdPekHF1ROqf4Jkq
	 SJHxVg/4yDU/6OvoyyOjYe0etPfVtkSJb1CpBZCRAmHwOJjINse5F9cK46Y+7ZtMG4BcS
	 HFL5gyk6SeN8QyULOFCk/+FCyxc377ZcnkunvS7fBLTJQQNAfQ5Yx3Zb8khobbeJnFXY5
	 8CzMgJzoQf4HhGbaYDt/RC50gNUO9tzT1tg2wD7S00w2ZLPsRlejhdc1SRxTaEiP1HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F/aI8D/0pmR/x1l1gYWlWO4OaxeUhYSwjnQ56bo0rgo=;
	b=LFXHziIfx87MFE3f8FpejW5wtzu2D17XSj3gD0ORuia04iIBtRxrU0iWfAvVDoWmgl2/
	 0QQea/xnSEfyEjVCpSQ5L27fwN2szw2EM2JFlBpO1KWgZN1mFSgA4RffD+g5D71ehzpgM
	 DbCgDwdHWDo6LcOmkHtFsYcvbAOb3cgXqYbE0Z5Gm9kwzPvXtTnq4Sk53aDkjQMXfJBNy
	 RJqfUR/q1wYOLSvww7BPog9qsMMSwlHjJvsw4QcOUsFaaf+ZvesYZlUWHCzpO4rQYL8W1
	 A9U5NUQL4Duh0yckbpItMOp5Vk3WTp+u9pHLQMDnOYwmI1SU+2+U10VgSmvFm0Cz4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Eq0KwLSP;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5352606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5352606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Eq0KwLSP
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so227415f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 15:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798412971; x=1799017771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/aI8D/0pmR/x1l1gYWlWO4OaxeUhYSwjnQ56bo0rgo=;
        b=Eq0KwLSP8/KHSGYQBm1tEHYfv0s9E5c0ZS+3/qyvWJk39Qly7IouCdxHsAd77DN9Z3
         naAneePWeD2qlpzfTtK7SK7GK5omprMixPtGluvQ5VZU5VEt79EOOf1w/vKqcn9uYRzN
         IdbWGnlq8Tje8nP/eDdn2kZC/SZUmlV84aWYIAD7JapvWwiFIIUm9z0fjRAWTBCSmBrm
         Y9pig7kE/ZFJgA06JDmN6MM/EhlEWeipBTiSnD8wbYg4uO2gQfZGXjoifOYwc813lxaM
         JlQAoPPWhdCWzbu3mirZELXZeEY2OYIKqKxJFVcD4a4z3TdsM5UGpKzTuW5AgBdCWvqN
         zHoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412971; x=1799017771;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/aI8D/0pmR/x1l1gYWlWO4OaxeUhYSwjnQ56bo0rgo=;
        b=EYYoVVIaXFuWLpPJYpilMZ+pthub2AvpU1svQYACOcOJnXZEPmfdBcMKse33iF186A
         B/E40vn0E1kUplTJN82bzOIu5bLIqfZQXDQFBHgjiFojvBuB1Rnmnjo7NieqnNrs8bSw
         kpBJD7okMgu3tWKhfYTGGI6jZxhaN8ccirk674f92n2EVuMVQic4FMwriAi96kq0JhVp
         z6eHcEvnYdTBaVQiwlyzKVumTY8pSgvTCmwBNCPIih9eDWr9qzNW2fd8vZsWXDZ+TZD/
         XtcETHQbe3ZY7XX4mGSaYpsusW6xhgmkUCeuY8+oY67BATUVIm3LhMZKmHsC0Edbbg9w
         HWzg==
X-Forwarded-Encrypted: i=1; AL+hErFW0/8/lZmsSKD+uySe9vzisHBCVHItTKFbVZPh9qRVfbl4VP2MWUgPO43F3HxbAUvwIawFZrnVAFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvEvDYYQ7ah9YeZO+FPH3+pChWDJTNHXIYSBuEP50+8N30Wkdn
	TbUqir7+2LGBQulWN0haBpwJeg+5oC++NwP8y5vjc6qN9k0DThoDFqCMJUpEK4oyuMs=
X-Gm-Gg: AZFdTZfL6bU8P6upMdafvgZNQLGQhpzJNEuzEcQVJfeH1SxiLwE1CnDaySTkWFcqlc9
	AnYZhQ4YhC3p2u+Q0U8J/+wEXho0CPNcb8leULVej5IpeFGtOvHMkyEtH0foYdV0ldb1KndBPeW
	D2OTftqTS9p3vgatx4qRjF1xYkIDfK5qvGt/ND0fAcm5q/xf1pa4ShJbuVEuSkRDIs3ikRXRaZW
	N+2jU6TL3vpD1bFNaKodvLUBQPYa0A0Mn3YWLamRgUn6TKfkxUpdtezPwj9An6krD1gJaUL2U0Y
	OlTq7U/t05v4ThiYDs/v3dvqfwnfW+u90mz/OW+vtUXVKd+YNHoVZUFqlFl77TNs+RLqd5U4JHp
	xsDv1FfexiS+voHSQxhJSmNFL9E+SiXduVkSnCKDuxrFsOilDkskZdCJ1NNVwk2cgAncrUYO2KR
	W0peJA43fXJLHWjFj+eXgzfuu+PtmqpLMnke/kcPxCzo8j63C4R4XKT+aAM15Dggo6/uYwQ+jxJ
	h89H5M8+U9nxuEXwk+dL3LcCvwkxzD4dn3d1soolOmVDC+f1DWXpdNS+9RWVRterbxc6GLD3bxk
	mVWEx5shU51NHS2aQZ0xy99cWsiMspkRJ8r+Lr5UI+EGMwLdtrICBR5IPJbWLQ==
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr270932555e9.15.1798412970290;
        Sun, 27 Dec 2026 15:09:30 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm385423755e9.0.2026.12.27.15.09.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:09:29 -0800 (PST)
Message-ID: <7de0a54e-2cf0-4ffb-bb86-791a3b331323@linaro.org>
Date: Sun, 27 Dec 2026 23:09:27 +0000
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
Subject: Re: [PATCH v4 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY
 when re-enabling RX
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
 <20261217064441.54496-4-vladislav.poplavskiy2004@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261217064441.54496-4-vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 06:44, Vladislav Poplavskiy wrote:
> After a Hard Reset the PM8150B can miss the source capabilities and
> leave a Xiaomi Pad 6 at 5 V. The PHY raises neither msg-rx nor
> msg-rx-discarded.
> 
> Reset the PHY when TCPM switches RX from off to on. A repeated enable
> during a Soft Reset must leave the PHY running. Unmask the interrupts
> before accepting frames because unmasking clears pending edges.

There is way to much happening in this patch in one go my guess is 
unfiltered LLM output ...

> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---
>   .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 106 ++++++++++++++----
>   1 file changed, 87 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 07eedf2..c601a3c 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -5,8 +5,10 @@
>   
>   #include <linux/err.h>
>   #include <linux/interrupt.h>
> +#include <linux/irq.h>
>   #include <linux/kernel.h>
>   #include <linux/module.h>
> +#include <linux/mutex.h>
>   #include <linux/platform_device.h>
>   #include <linux/regmap.h>
>   #include <linux/regulator/consumer.h>
> @@ -101,6 +103,9 @@ struct pmic_typec_pdphy {
>   	struct work_struct		receive_work;
>   	struct regulator		*vdd_pdphy;
>   	spinlock_t			lock;		/* Register atomicity */
> +	struct mutex			rx_lock;	/* Serialize RX with start and stop */

A second lock but why we already have a spinlock - now we're adding 
mutex too ?

> +	bool				started;
> +	bool				rx_on;

Two flags what - why - repeating my point about stuff just mashed into 
one patch.

This patch 100% needs to be broken out into the three ? separate things 
you're trying to fix here so they can be reasoned about.


>   };
>   
>   static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
> @@ -124,7 +129,7 @@ err:
>   	dev_err(dev, "pd_reset_on error\n");
>   }
>   
> -static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
> +static int qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
>   {
>   	struct device *dev = pmic_typec_pdphy->dev;
>   	int ret;
> @@ -134,6 +139,8 @@ static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_
>   			   FRAME_FILTER_EN_SOP | FRAME_FILTER_EN_HARD_RESET);
>   	if (ret)
>   		dev_err(dev, "pd_reset_off error\n");
> +
> +	return ret;
>   }
>   
>   static void qcom_pmic_typec_pdphy_sig_reset_work(struct work_struct *work)
> @@ -404,10 +411,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
>   	return IRQ_HANDLED;
>   }
>   
> -static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
> +static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx);
> +
> +static int qcom_pmic_typec_pdphy_write_rx_ack(struct pmic_typec_pdphy *pmic_typec_pdphy,
> +					      bool on)
>   {
> -	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
> -	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
>   	unsigned long flags;
>   	int ret;
>   
> @@ -418,6 +426,56 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
>   
>   	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
>   
> +	return ret;
> +}
> +
> +static void qcom_pmic_typec_pdphy_disable_irqs(struct pmic_typec_pdphy *pdphy)
> +{
> +	int i;
> +
> +	for (i = 0; i < pdphy->nr_irqs; i++)
> +		disable_irq(pdphy->irq_data[i].irq);
> +}
> +
> +static void qcom_pmic_typec_pdphy_enable_irqs(struct pmic_typec_pdphy *pdphy)
> +{
> +	int i;
> +
> +	for (i = 0; i < pdphy->nr_irqs; i++)
> +		enable_irq(pdphy->irq_data[i].irq);
> +}
> +
> +static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
> +{
> +	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
> +	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
> +	int ret;
> +
> +	guard(mutex)(&pmic_typec_pdphy->rx_lock);
> +
> +	/* TCPM can request RX before start or after stop. */
> +	if (!pmic_typec_pdphy->started) {
> +		pmic_typec_pdphy->rx_on = on;
> +		return 0;
> +	}

Are we arbitrating that the phy has started logically or that it has 
hooked tcpm_port ?

I thought tcpm_port but then I went through the upstream code, tcpm_port 
_should_ be OK.

So this is flagging if the thing has started logically.

> +
> +	/* A Soft Reset can re-enable RX within the same session. */
> +	if (on && !pmic_typec_pdphy->rx_on) {
> +		qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
> +		flush_work(&pmic_typec_pdphy->reset_work);
> +		ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, true);
> +		/* Unmask clears latched edges. Open the frame filter last. */
> +		qcom_pmic_typec_pdphy_enable_irqs(pmic_typec_pdphy);
> +		if (!ret)
> +			ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
> +	} else {
> +		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, on);
> +	}

This gets more to my point about mushing things into the same patch - 
whatever is going on here needs to be reasoned about on its _own_.


> +
> +	/* TCPM ends the session even if disabling RX failed. */
> +	if (!on || !ret)
> +		pmic_typec_pdphy->rx_on = on;
> +
>   	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
>   
>   	return ret;
> @@ -450,7 +508,7 @@ static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
>   	return ret;
>   }
>   
> -static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy)
> +static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
>   {
>   	struct device *dev = pmic_typec_pdphy->dev;
>   	int ret;
> @@ -473,7 +531,7 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
>   	if (ret)
>   		goto done;
>   
> -	qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
> +	ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, rx);
>   done:
>   	if (ret)
>   		dev_err(dev, "pdphy_enable fail %d\n", ret);
> @@ -493,7 +551,7 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
>   	return ret;
>   }
>   
> -static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
> +static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
>   {
>   	int ret;
>   
> @@ -502,7 +560,7 @@ static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
>   		goto done;
>   
>   	usleep_range(400, 500);
> -	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
> +	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy, rx);
>   done:
>   	return ret;
>   }
> @@ -511,25 +569,31 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
>   				       struct tcpm_port *tcpm_port)
>   {
>   	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
> -	int i;
>   	int ret;
>   
> +	guard(mutex)(&pmic_typec_pdphy->rx_lock);
> +
>   	ret = regulator_enable(pmic_typec_pdphy->vdd_pdphy);
>   	if (ret)
>   		return ret;
>   
>   	pmic_typec_pdphy->tcpm_port = tcpm_port;
>   
> -	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
> +	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, pmic_typec_pdphy->rx_on);
>   	if (ret)
> -		goto err_disable_vdd_pdhy;
> +		goto disable_phy;
>   
> -	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
> -		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
> -
> -	return 0;
> +	qcom_pmic_typec_pdphy_enable_irqs(pmic_typec_pdphy);
> +	ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
> +	if (!ret) {
> +		pmic_typec_pdphy->started = true;
> +		return 0;
> +	}
>   
> -err_disable_vdd_pdhy:
> +	qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
> +	cancel_work_sync(&pmic_typec_pdphy->reset_work);
> +disable_phy:
> +	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
>   	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
>   
>   	return ret;
> @@ -538,11 +602,11 @@ err_disable_vdd_pdhy:
>   static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
>   {
>   	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
> -	int i;
>   
> -	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
> -		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
> +	guard(mutex)(&pmic_typec_pdphy->rx_lock);
>   
> +	pmic_typec_pdphy->started = false;
> +	qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
>   	cancel_work_sync(&pmic_typec_pdphy->reset_work);
>   
>   	qcom_pmic_typec_pdphy_reset_on(pmic_typec_pdphy);
> @@ -581,6 +645,7 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
>   	pmic_typec_pdphy->regmap = regmap;
>   	pmic_typec_pdphy->nr_irqs = res->nr_irqs;
>   	pmic_typec_pdphy->irq_data = irq_data;
> +	mutex_init(&pmic_typec_pdphy->rx_lock);
>   	spin_lock_init(&pmic_typec_pdphy->lock);
>   	INIT_WORK(&pmic_typec_pdphy->reset_work, qcom_pmic_typec_pdphy_sig_reset_work);
>   
> @@ -600,6 +665,9 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
>   						irq_data);
>   		if (ret)
>   			return ret;
> +
> +		/* Do not replay an edge from the previous PD session. */
> +		irq_set_status_flags(irq, IRQ_DISABLE_UNLAZY);
>   	}
>   
>   	tcpm->pmic_typec_pdphy = pmic_typec_pdphy;

This might fix a real thing or a series of real things but the fact 
several things are concatonated into one patch makes it basically 
inscrutible.

---
bod
