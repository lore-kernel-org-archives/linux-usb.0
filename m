Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071965;
	b=aY/3te+nf11G9e5Ys0Mh5vq9cXgDWcBpjd/AaZYNobSKOrHJq5crEZeR6+vLIg1wu8P1
	 zbJqE2/BzUAmw0xDN77MitnTKLosT4MgHstAab2JXRp6O/IWfJfNfbgBeqle1D/3Zbvrs
	 CspeRftBKxrXv8Vy32oTevI996Lijx/5tiMbyqscBctlmJZxp+wTXEaVgF0O0Ot4L4ueP
	 v+dCR5ZhXe6QRaIKC+2RipXsT5SI267d3Lm2WQP+rZQ8/MTdTsY9yqnDeb/w+sM0nnieI
	 LlI7QC/FD+iWrac4LevGd0RtBIB93y4+cniDyAgWfvE8rW2SF39u7O/VxnmXGzqUKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
	b=TvS3+ckKITpqpd0muVRit9sI99To6kN7twZeSwwu585OsdBi4zZGWvoLUhHwpj6UqIuE
	 cJ2Vwb6Kogs5tAhfFerzBqx9F3KRY2FZaBDjbtmjVAtw8SiC2bpSVPwCCO5YqWnbr1UAK
	 GeifaFy5t8nuTBh6T1d3Ox9LrGXXISoZQlKTlEIQJkknApDVSnSjD/Xvth0eTE1foS8Ha
	 1NzU/lTsDVMnms5pXqve1M9UfZAIPCuyKduNiC22OtcdE1xTmiSNBJZnvCmT0hv71pQL3
	 M9jXMHXiK2edvgjQh3LtVpYanL0lMOTJ+biVRwzDjTDzwJc923T7xEe812t51s5+QXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sA1zNOB9;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A89606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sA1zNOB9
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1074423f8f.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071962; x=1797676762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=sA1zNOB9KehOEew6NhapmdxQso8DlkPRuHHRZ5Ql7Z3jVEgyiVZ7lmHO9Op/6oYsg/
         Z9lxZPOH/e95VkOIInaRVOJHpCpXevvYBpDmjxkFKUrjXo+/ZmKjGB+ukz1SghmZnJr5
         ml9eva0/cBkIlWBtjAtZ4CaiIzTkTJj2vKe+K6qoj5QZdpsSpt+cgAgmFQ5A7gPfrxIg
         Z+8qa3dn8+1r7YsTNRQ3ZZ/tdPBwjnthgh5m87vAWM7wYqoJg6f1eyrLFrYM2Er4u3IZ
         p7xjMK1GkYK6devDlqPcTp7FUUMuh1QVjvBwcomYnSCPbpn23ybsCpF+AQK5FFRYeoX/
         BBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071962; x=1797676762;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=CR+bZ9gdy+RZIiFDFT6ZBoQyTg2bepPejK7ShNV5Bit6NFi7o5xCtSo5i715OsM9Q/
         4CAWTbfQoe7SBPaypoVZ74bC1YiYp8qYwIX5FJAVLx/b70dfWtTaMWwm/ObXZI71K9CU
         BGMOroRcukKRELhSWUAD1HfcdqpmkqoTfE2iLEabLwcuRe98B4ezeM2z3OcXooqPhiDY
         wA9ihenzoI3VU75LTtLTU0qSmXinfhfvudVM168DHbC9KZx4ZqJSJ0fYFq9NGLEW2jFH
         NEfYWZ8FstVFvdeqQrVeNcEGTnD6mGx30pSzLz0xL99iaWfcBMh+lh7P2/ZIqVDKHO6R
         aDHA==
X-Forwarded-Encrypted: i=1; AL+hErHJwlcdzpFa1EzdR42KvAONbX3o16/yM3wb7qmJ2tkyvTno14EEmuYUijik7iHOiQwA2tkBX35IQAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGerpCtHdCOoYbsdZL8XY6DWqpSxt7BEqwWN5R4tEVS1sc6JstD
	i3Du2J4odR6knJzjxEEaCOQQf5E+vMJUkRTJRreZuwBgzczSmzvOpMA7HQxxayJ2wS0=
X-Gm-Gg: AZFdTZcDUtVyr96qtP8qhLgFsoCTdCLMblVGngTr7R4AGnNLEmHFXf6Y3zd4PEmX8Tt
	ufgUEMiMgaR/cEpBZWSpvYT/c9cjdywJt4niNDxmLPnurTad/E6zmyhE9M2NAUwdPAxS/IfuoZx
	sK5hgIiIXTnGHFgEuSuyNBa2d0oinTiRiZzTE9rxr98yaZ5qqimoPyFhgsBxXdbu6+W36qMawEI
	PYuRzHMvsyP2/32GwzCR8EgMMVICAu0KdFWjeQokoYTJDihLHmJsFWfJMDoeRKW+/047rvvIqY7
	FGp7WlK82FCXVUyHbk0RMpbXuT7XvDNMcp14Ou0hmIkD6c7pBECycDubtWLBrMf3KcneW4BXf1X
	X4P0IgaGfMccxKa4bvzrz0HcfnE8Ie5hH6Oi1I7QbPnjyqanSYWt6nQd/mfA0L2Grz4o1EXx44d
	7eX+sedJBeHvloRsR5OWaeezOauJL5xRwaCOAsQFtXOVxi0fn7Uwyp8KKamXg0VdqAlX2/bLy4V
	m/Sjl7bSs2rRnl2qDDtYGYKy0yxAjxAnJ2z1ehyOXLdX3rPGcxzUx5cEk9D+QTuJVUOZI2Flbty
	9tiXv9TN+aUC+gwVY7EezngsNh6kuC+lHFYcpq3oNt+nMYGz7GfjYaM7u7TXajAdU+BCh14KMRO
	E5rAPwklK0dToTLU2XPIDEiOk3GGQAw==
X-Received: by 2002:a05:6000:1861:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e4e6a969d1mr2921092f8f.40.1797071962255;
        Sat, 12 Dec 2026 02:39:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11765045f8f.22.2026.12.12.02.39.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:21 -0800 (PST)
Message-ID: <da703860-6b18-4b48-989c-d3b5a386a2c9@linaro.org>
Date: Sat, 12 Dec 2026 11:39:20 +0100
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
Subject: Re: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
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
 <20261212103055.170862-10-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-10-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> The first USB controller of the Amlogic T7 has a USB 3 port, but its
> PHY is not described. USB 3 devices on that port connect only at high
> speed, and the SuperSpeed root hub stays empty.
> 
> The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
> from the 100MHz PCIe reference clock.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
>   1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 28c98ce13526..1d18db52fbd4 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -4,6 +4,7 @@
>    */
>   
>   #include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/phy/phy.h>
>   #include <dt-bindings/power/amlogic,t7-pwrc.h>
>   #include "amlogic-t7-reset.h"
>   #include <dt-bindings/clock/amlogic,t7-scmi.h>
> @@ -267,8 +268,8 @@ usb0: usb@fde00000 {
>   			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
>   			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
>   			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
> -			phys = <&usb2_phy0>;
> -			phy-names = "usb2-phy";
> +			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
> +			phy-names = "usb2-phy", "usb3-phy";
>   			usb2-lpm-disable;
>   			status = "disabled";
>   		};
> @@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
>   				#phy-cells = <0>;
>   			};
>   
> +			usb3_pcie_phy: phy@62000 {
> +				compatible = "amlogic,t7-usb3-pcie-phy";
> +				reg = <0x0 0x62000 0x0 0x2000>,
> +				      <0x0 0x3a080 0x0 0x20>;
> +				clocks = <&pcie CLKID_PCIE_PLL>;
> +				clock-names = "ref_clk";
> +				resets = <&reset RESET_PCIE1_PHY>,
> +					 <&reset RESET_PCIE1_APB>;
> +				reset-names = "phy", "apb";
> +				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
> +				assigned-clock-rates = <100000000>;
> +				#phy-cells = <1>;
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
