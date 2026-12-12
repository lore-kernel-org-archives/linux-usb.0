Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071988;
	b=st0lDAiRILUGor4KD80f5TO1wWXuMVpQr4MmWya82OEdOKL+yzj3LPzXhdB+hpySjVju
	 TmtEqb9xHZ7b7Wcz+q9VWR4lm3rlAE+O5VqYfNnhzB1kdpxqz0bXH7Zm+nsgbEEv9NLNb
	 jvWDF5+jZZtqX8zQaKibUnBUMSnN4UNlZVhgKcPv91+caz66/vBjzOZlQPfFdZL7sNePl
	 QKIXa2S6cm7f5yt7p6udRrVZgOXTaQ82kBQoyxBGfTIwIFczLsI8/cmONdc32Vyy1EEVH
	 E0rKG9kU/rW3r9tjVsFzvXPfijMxStwcRkACWX260qt7zwbw8H13TstUPiJGyau2c5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
	b=jfalMABH1YznopwzSXw8qMVZIzmOP/eGpRgFuLBYYM6x9Ko1TqLOADlbX5R179Ld/MbG
	 5CrR6uj6pmiU9XaKtGEqdKs0dm6L8XK/RWr6vj1RTaXnT/r00D9hX7j7WPnvvS8i233GZ
	 qLRrcSoDqbx8YwG3gUAoognZ38+NhjSLf3DG0SmPAOWjT9SD269hHPhF+rFsmI8smoLAw
	 uy1/16OdJXgdsVWh12PANlmigsBB+4RYbf71PLk12qWq/W3Vfo3FuPh+luGvsV8fUwfx7
	 7rUa95/CTolQwFjovh65dCiqkHY7cV9yHGoznbtf8r1FaUOJuGGQytsblBFQL4LSn1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+FUuUAH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5DC606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q+FUuUAH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so970456f8f.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071986; x=1797676786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=q+FUuUAHY7+pxYAR+EwjV21uBy/rJBUW4ocRFIWT/CMVnwh+MssAEqNYmMqZ4w+4iC
         Oqy2PElauViaecBd87jPTo03vq36WBg4+E1qxEcG0H3k0cCXYSGNGrmAT1f5xOBt5fmp
         XJYJiwSWqh8erXoh+Bmxt6YudApmuVhsDEIDJ6HXdq2oXpQ4Po2WapUvhBDc3gMg6qkW
         F23GHKrMJeBTscRJ35T74/NsC2K1E2Sco8ggEmp+TtILnHo1Bi3zlP3NFeOI8AJSBzsa
         DW+UvKX7jTM1R6nkC26vCHZF+gKNLZAZ1H3nHZTD8+486YphX/rNMIuFS5Usct7dqcav
         r+jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071986; x=1797676786;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=JOENftaCIyJVFMLTIbzjOUneEwZct+zESlda3pmO9eUHGqp2FaJ6L5iMjf44q6rpr9
         l7Y5aaUU5uA0hjIY/4pbOKP6neZqbW0+sJyuMvvPGut3zAPxoXE74J+QbwRhL1ohRrOD
         LE5Y9RM/N6nx7jLNGPxUItFS5HrT+OGyLWJXL/2WyPejS6DAtiqokbHL+a0jPlqfOr6W
         tYBaWvHkzYDq95PnCa9ZO+Cx5+UIQfkvy3hxTSGhe3dPJr+TDMILyLgon7Mb/82uAZug
         fuKKzEDNQXSHuXPP+BpSyFiQjl9/TSD0rEdEkth5Qpv7WPtdp0JCXEtCGovoye+sTEe8
         zZwg==
X-Forwarded-Encrypted: i=1; AL+hErFmOY3tk6l9AQLwtDFj40kFi4dkFvy830rB58mUde7oopdxmlDTfDsgqWU0b6/td/AAH89uCU/EfUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ90dXYv/7Uk0+KPSexo3ujJDbKxJql5JWA0UFQ/xfsvEEUWcR
	Ol74IuLRzSt2AF5IO9Bc8DgxfRhy6t8lxLFQSorO0E4FZeWpzK/mXxXtxBUHVYRmceM=
X-Gm-Gg: AZFdTZegA9h/7AlVnK3AIXP6K/NCHseIbXfq77e456DOMxeawmJkvsSS/Ug8BgLBqfO
	IAcjnRlrDP+zH0MbjbKCJVbLRCZD0PeOIH7WNh3hhU6RI4LwlE+Zr/BfeGXC5yjcy2wFhj9V+uL
	P8yPUTDjwwBWp3Clt9o9OAPCEllFVtsxEQCCrUV2Zq7JAdy7gatS6FtSEIUVSQrD7gXwV4GDov1
	hkYIAhfjeIt/SLciM2SypkCNwN802E6T3y2re5vDrQ7SD6FdkZUzIgfxekjf1hDqvyqLDwwsYZH
	jfo43jSoSyYR6tzP8S376DsiFmwQFxJWk1tPRwjq7i2VhNwmgKfYQ3/ZVHIYR/n9R+3RDKj7QXO
	y++mmPT7wOq1V+CSgEfVGWnvuw/bqDhji59EtqC1kutbTnI+RCPZ6Z/Ah2/1BvT7TMJCDGRK1wd
	pFcZlRiyFMUNcYtg0bTTTPB3bKXg6uNcQXlmDiqWgbmbZOtcCQsacM/XCYW5dcbbIevozJCZCLa
	RUaJdjGG7fDvwPNcQKhX7eDrvrojpns2cPelHeKuXmchlqBPv74mh+iPbn0tC/a/rBcOWC3/7C5
	xn3BPqlaW8MhSHCrvOI0aqcUKRi59vNZ7nXEkJEuCFjyCPcGuumIGEkc+3dqU8Mfz3rIHKDcx9n
	exHO+UJBnyX5ZdJm6n7xoIEJeJYPRTw==
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr2575074f8f.49.1797071985515;
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm11117811f8f.45.2026.12.12.02.39.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Message-ID: <9c62343a-de1a-4aaa-84a6-b9b71da1ae09@linaro.org>
Date: Sat, 12 Dec 2026 11:39:44 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-5-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> The USB controller of the Amlogic T7 reports 64-bit addressing but uses
> only the lower 32 bits of each address. On a board with more than 4GB
> of RAM the command and event rings can be placed above 4GB. The
> controller then reads from the wrong place and never answers. A plugged
> device is not detected, and the only message is "Error while assigning
> device slot ID: Command Aborted".
> 
> Only the host role of the controller is supported.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/usb/host/xhci-plat.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c16..4a5065193e39 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
>   	.quirks = XHCI_RESET_ON_RESUME,
>   };
>   
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
> +	.quirks = XHCI_NO_64BIT_SUPPORT,
> +};
> +
>   static const struct xhci_plat_priv xhci_plat_brcm = {
>   	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
>   };
> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
>   	}, {
>   		.compatible = "brcm,bcm7445-xhci",
>   		.data = &xhci_plat_brcm,
> +	}, {
> +		.compatible = "amlogic,t7-usb",
> +		.data = &xhci_plat_amlogic_t7,
>   	},
>   	{},
>   };

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
