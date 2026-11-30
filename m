Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041500;
	b=frUH4JcUxr06r2665AU59EgU4YDfs9HMHbHas0sC+Nw+BtnLa4sD3G+3B581xQUlVuj1
	 K7GgCo6Q2okun4uteTno1uNRzxyb2LCenuVn+DaN4pZKFlLjkOBbmb0LE3XnAMElJgSwZ
	 H/Zkfz/5PjVc3IQB5cSB/H0dMkfTFoX5eISnTTteGC4c8FvELmaicZAtTakkAF1NCYzTH
	 qRj2Xjl9+JPpHiYEYiuaIXodSfxTTHvvPnxDLlVidemkcnRIGTAAhw6j8Is86b2aMON3n
	 8rJ4fCsvH1efKaaYpIHwFFQ2+wBEZatR7zlrogoP0gHqgSUtMN5ecrZml7hf2oMHDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=50yiGBJ76fsrh1QYbHTejN2MTZh8NMJ+v/h8Q8kkgV8=;
	b=Xt7cNo27SfXhbY4qCYCFlBxclPG+0C1FhRrhwaL7JYo3AC+A08DR9fo7vtZqS1cQVh4m
	 FzyQFVTKQlsnYCRIdbT2BwKm0Uxg6awAEx75eQK8Kzg92rGOKfWx8YB0rjbrn/8PQWlne
	 1D04tAAbYGq+XxhRPD8cLxjrmaPdtwZU65IW3OVLy+RHpQ2EK0Y5wQ7j96+IJsy6CmG+Y
	 SIe7NujSTHitJp1LbpDNZarGs41LS+9fiCD2EZVZ5x+uBsj5BzSotix15yh1CTfYRJMiy
	 y24UKkf1NU/nQFi4HWeLqMVyRzDNiUb9U/E2qxUHwJUc1VX06vwatxe3PDD5zb1OuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=boDq502c;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3681D606A31C;
	Mon, 30 Nov 2026 12:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3681D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=boDq502c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796041500; x=1827577500;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=50yiGBJ76fsrh1QYbHTejN2MTZh8NMJ+v/h8Q8kkgV8=;
  b=boDq502cJNnxk3VTiH/9E/AL4r1xOirsXXH3aZ8gwNAVmZBI2Af3heTr
   IYKiAczd0odDAuXSIG+olDBx9MVj5lb4hNxd7P6ws7GksVu/qtzdrHgtE
   ndNK/ecrDE13PTQ+nXhakJ94GHm7zgv9Ik7s4YkhcsKmwemzFY8y9qHaN
   PEMOP4MIpvq9BiG9v6XJ5P856yfXxy+ylVtt1nzfaP+5M+ZEQ8UxL/qWK
   gPsMBq20RCZHTs1BvSkHPRVD1dbX48UfIEJvZmsfNz3a53AY8doEn4W5V
   4PZz7ALlTGYknbhbdhIpXoumw5/8J5siF18SoXX2OdAWeuBL/3HExCSS5
   Q==;
X-CSE-ConnectionGUID: /N4xIOJwSHOr2nlFn4xkdA==
X-CSE-MsgGUID: rDruJIryR8OOcJVkt4N4PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4866520"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4866520"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:24:56 -0800
X-CSE-ConnectionGUID: F08EA6u5TpGNbUv1J5raCg==
X-CSE-MsgGUID: utNFOvwrQMG1oPGZh0Po6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12780880"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 30 Nov 2026 04:24:53 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id E208698; Mon, 30 Nov 2026 13:24:52 +0100 (CET)
Date: Mon, 30 Nov 2026 13:24:52 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Casey Connolly <casey.connolly@linaro.org>,
	linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 1/4] usb: typec: qcom-pmic-typec: pdphy: disable the
 PD PHY on stop
Message-ID: <aw1rFCWjbtU6MoIN@black.igk.intel.com>
References: <20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org>
 <20261125-topic-tcpm-qcom-fixes-v2-1-6fede9a69f6f@linaro.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-topic-tcpm-qcom-fixes-v2-1-6fede9a69f6f@linaro.org>

On Wed, Nov 25, 2026 at 12:04:17PM +0100, Neil Armstrong wrote:
> qcom_pmic_typec_pdphy_stop() only terminates the ongoing transmission and
> clears the RX frame filter, the PD PHY itself stays enabled.
> 
> Use qcom_pmic_typec_pdphy_disable() so the PD PHY is also turned off
> before its supply is released, leaving it in the same state as before
> qcom_pmic_typec_pdphy_start().
> 
> Assisted-by: LLM
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>

> ---
>  drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> index 435e07659d65..08cf65951796 100644
> --- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> +++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
> @@ -545,7 +545,7 @@ static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
>  
>  	cancel_work_sync(&pmic_typec_pdphy->reset_work);
>  
> -	qcom_pmic_typec_pdphy_reset_on(pmic_typec_pdphy);
> +	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
>  
>  	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
>  }
> 
> -- 
> 2.34.1
> 

-- 
heikki
