Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585042;
	b=2BnjrXDEDdgUm92WeoOF+Y9hKhbSbos8tvzqioN5n+TD9+XH0TcllZktXHyyi72SZn0u
	 XcMrGiS1csXetMkYrZJa7qN56BBN0K6STLNa3lrcPg7F36HXY8kGGDV2bkkWVs2Dix5jt
	 p5n+lKT9zmdqXNozrZ2q5UvsQjJw5Cae8YoS8M5Mi7LHzObPHRExkUSRKJTtdTMxv+em1
	 Keqov90/i1KjFfD9IGayiRdpsZr9QkKIGLEBTaOaJPtZFLWIn1t+3VMng+7Ic5CdPlzqv
	 w2JAZ+glodhmP7dhHL0IcEBB1rplL/TJs4Up0SvC713fd2AmUoR7M+BQlwf2r1RLXsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kjRT3Kesl+6jufHC/2E+jpqgQG+s4r17br4g6+l8oqI=;
	b=lE8fQRFS/xRiCACHZN0CnaEQC/ixVuB4og/EDpyb3SBQu+iz9Aes6zVlkmylrlVg4vFQ
	 C3289souBSIjUGaCVe84LSIyYN/bI2K/M9uw4edZ2PpPGnL6RSFvvGiaRg48GtGFuS4Di
	 Vfq+El8xsZdLD7ApqAv/12CDJYxkkT1rUBl2tBjX5OV9ZxD21sw2ovmcPG5k3QgRGLf0e
	 a2yui0rqvKaJKSz4MkfoYCcZIYffgUImz3xUj9M+e+eOtsRNvyRx1ztz4o+mRONhvxEpP
	 IdDVnZF65hEPPsukQHCVemstEwDG3LQdic4LPwQf10E59vzgzXxqQ/6qAk9wHVNDclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQO4Hvq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6DC606A31F;
	Tue, 29 Dec 2026 22:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQO4Hvq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F317A1F000DA;
	Tue, 29 Dec 2026 22:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585042;
	bh=kjRT3Kesl+6jufHC/2E+jpqgQG+s4r17br4g6+l8oqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UQO4Hvq57AxL/EXFllug3ifL8F/gSmff1bXRTcyUwiBsOi4JuTj39wSx+pl1WrZQu
	 jqeJcQ16bSVAkEmGO7CwcjTo+/SjW1UuaLabFVovVIjDo+U5h6kOSM0zvmpJq3zl6H
	 /KyZCrnE33NMlDMwI2p/OOume0ZqukcSmAFT4A9sdCGowDS0DlSZejxfxrzatLTHZr
	 HNuA4nc1s8DrCrZ/tSYGn0tV79PLumVbMMkmiE9MFFly78AWxOYUtcRgx9ffSyCADY
	 XK2lqtcGJ9jpKXwTSNNP62sjqqlKWr59W8mtjyGxOcCAu6RF4zpnNO1JmZsTv7wXOc
	 W5b6sQ7Uc3CYg==
Date: Tue, 29 Dec 2026 16:57:20 -0600
From: Rob Herring <robh@kernel.org>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
	krzysztof.kozlowski@oss.qualcomm.com, conor+dt@kernel.org,
	krzk+dt@kernel.org, p.zabel@pengutronix.de,
	wesley.cheng@oss.qualcomm.com,
	Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/6] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
Message-ID: <20261229225720.GA3951628-robh@kernel.org>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>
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
In-Reply-To: <20261228135115.2721732-3-faisal.hassan@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 07:21:11PM +0530, Faisal Hassan wrote:
> On Qualcomm automotive SoC sa8255p, platform resources like clocks,
> interconnects, resets, regulators and GDSC are abstracted and managed
> collectively by firmware.
> 
> Add a new binding file for firmware-managed USB controllers where
> access to these resources is exposed as two power domains:
> - Power domain: Controls power supply (GDSC) to the USB controller
> - Bus domain: Controls clocks and interconnects for data transfer
> 
> Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
> interrupt, and high-speed only controllers have neither, so both shapes
> are described. High-speed only controllers also select the UTMI clock
> as the PIPE clock. The resets are optional, as firmware resets the
> controller when its power domain is cycled.
> 
> The binding makes power-domains and power-domain-names properties mandatory
> for firmware-managed platforms. Clocks and interconnects are managed by
> firmware through these power domains and are therefore not described.
> 
> Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> ---
>  .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 187 ++++++++++++++++++
>  1 file changed, 187 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
> new file mode 100644
> index 000000000000..7a622a97ae6f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
> @@ -0,0 +1,187 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
> +
> +maintainers:
> +  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> +  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> +
> +description:

If you have paragraphs, you need '>' modifier.

> +  USB controller on Qualcomm SA8255P automotive SoC where platform resources
> +  such as clocks, interconnects, resets, regulators and the GDSC are
> +  abstracted and managed collectively by firmware through SCMI (System
> +  Control and Management Interface).
> +
> +  Access to these firmware-managed resources is exposed as two power
> +  domains, one gating the power supply (GDSC) to the controller, and one
> +  gating the clocks and interconnects used for data transfer.
> +  Both are SCMI power domains that are only switched on and off, and
> +  neither carries performance levels.
> +
> +  Controllers with a SuperSpeed PHY have a USB3 PHY and the ss_phy_irq
> +  interrupt. High-speed only controllers have neither.
> +
> +properties:
> +  compatible:
> +    const: qcom,sa8255p-dwc3
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 5
> +    maxItems: 6
> +
> +  interrupt-names:
> +    minItems: 5
> +    items:
> +      - const: dwc_usb3
> +      - const: pwr_event
> +      - const: hs_phy_irq
> +      - const: dp_hs_phy_irq
> +      - const: dm_hs_phy_irq
> +      - const: ss_phy_irq
> +
> +  power-domains:
> +    items:
> +      - description: Power supply (GDSC) of the controller
> +      - description: Clocks and interconnects used for data transfer
> +
> +  power-domain-names:
> +    items:
> +      - const: power
> +      - const: bus
> +
> +  resets:
> +    description:
> +      Controller reset. Optional, as firmware resets the controller when
> +      its power domain is cycled and may not expose the reset to Linux.
> +    maxItems: 1
> +
> +  iommus:
> +    maxItems: 1
> +
> +  phys:
> +    minItems: 1
> +    maxItems: 2
> +
> +  phy-names:
> +    minItems: 1
> +    items:
> +      - const: usb2-phy
> +      - const: usb3-phy
> +
> +  dma-coherent: true
> +
> +  qcom,select-utmi-as-pipe-clk:
> +    description:
> +      If present, disable USB3 pipe_clk requirement.
> +      Used when dwc3 operates without SSPHY and only
> +      HS/FS/LS modes are supported.

Wrap lines at 80 char.

Can't you just check if there is a usb3-phy entry?

Rob
