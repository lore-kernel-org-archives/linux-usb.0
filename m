Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474142;
	b=bzv3KkdsHCKP61G/PThUUpbKwlv4IYHI6UfL572D56kje4W/1O3YdPaiw+Oq7FP8V2nM
	 rKiPQOJac85l0dNhoqgiUFI7+EFYoEefvdYm3P3YZkiSHGvx9vmi4Ooa3SQjEGLnB4uxU
	 YgN7BaIx03XDunigB29OSbuA0wZJ2llkJHNbW8rw50W2pzhaBa568cm9cJResWBJFsYHV
	 Fbi4B+vss5VC1ZkF3ub+mU/jby66Iw1eznxh9ON8l6Ib6xuSiiIys9gBLr5zxMSEJIGpB
	 Vs5czLXe/iIZlbaVBgRZbwd9lPb9wjD4qgpeDAbw1NGJOOcx6wbUXO5c56xbbU4kiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474142;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qEEtMUYUYzMBbV2CgzyUow+S8ONxS1XRtfuJq/czcXQ=;
	b=FkDKSEYnGVaat3pMvIeuRztnDNdrOhwDYzlFlSQeiZpczg3KqWbjFviFrAq+44AuK9M2
	 /Q8tfcRhk6D6Utq8nZgtoJvxTkA8GLVpqCD6NnuWAtIikM24MtZM7uHNyX+/WSKisE5wV
	 m6EekgXYL0lAQX9bwKEcsjUR6qalT8rxvfghdVLKY1/3ut3LiALLXkJNdZKsCLenukSC1
	 YRPx7F2lgChVLJt0N5/ZjzYgrVXoIU9K9Us6ChXgsGojwlu1fVZ2YJm7KKk2YgX4bE6mf
	 Vg3PzL1QdXhijhrsoarCujO2YR+AmiQmEazqaUUrF+zaEwIXeT0qkNRlF9VrraV+0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DafpFHp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9DD606A31F;
	Mon, 28 Dec 2026 16:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DafpFHp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA37C1F000D9;
	Mon, 28 Dec 2026 16:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474142;
	bh=qEEtMUYUYzMBbV2CgzyUow+S8ONxS1XRtfuJq/czcXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DafpFHp4N9TRqi7bE1Lvch9iZthElQvzceNVeJadxD70mZ+/NBNPx96waLZCriPh2
	 gDQ9Ozj9dtFxTdXZ45ASGu4NVqaiNjX66glWVPY9rYSX0z/0p9cOiCIpUeLZLN6wLN
	 9BvZ6Cgrlxa4N6HSGMk61KkOfv6UFX/8pjXiJp0wyFm1rnOUL2ff78Eo74Yq2AScID
	 hYX2MPq89NtcPM7Pdcg0dZOp068OOKCokxxT5/HLdqGr9GCVJgIhGNH9biS+d6eGwX
	 NKzycgY86Y5QgVEO9cnXRkH4ym8wEFyP7P1UZ6cxOHdggTxYT/VNwnqHs0TJ0DlwU1
	 8R3cTwgpjQF4g==
Date: Mon, 28 Dec 2026 10:09:00 -0600
From: Rob Herring <robh@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, balbi@kernel.org,
	heikki.krogerus@linux.intel.com
Subject: Re: [PATCH v18 1/3] dt-bindings: usb: add USB HS connector mux
 binding
Message-ID: <20261228160900.GA437253-robh@kernel.org>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>

On Sun, Dec 27, 2026 at 10:00:48AM +0800, Qianhui Xu wrote:
> Describe a USB High Speed data-line multiplexer that selects which of two
> connectors connects to one controller. The mux and both connector endpoints
> live in their own node, separate from the USB controller, and the node
> points to the controller whose role switch receives the selected role.

What h/w is there that's a mux and not part of some other device or 
doesn't have power supplies? Please point to specific h/w.

> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/usb/usb-hs-mux.yaml   | 120 ++++++++++++++++++
>  MAINTAINERS                                   |   6 +
>  2 files changed, 126 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
> 
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and takes full responsibility for the content.
> 
> diff --git a/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
> new file mode 100644
> index 000000000..8497eaa31
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/usb-hs-mux.yaml
> @@ -0,0 +1,120 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/usb-hs-mux.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: USB High Speed connector multiplexer
> +
> +maintainers:
> +  - Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> +
> +description:
> +  A multiplexer that selects which of two USB connectors is connected to the
> +  shared High Speed D+/D- pair of one USB controller.  The driver exposes one
> +  USB role switch per connector and forwards the selected role to the USB
> +  controller's role switch.
> +
> +properties:
> +  compatible:
> +    const: usb-hs-mux
> +
> +  mux-controls:
> +    maxItems: 1
> +    description:
> +      Phandle to the multiplexer controller, for example a "gpio-mux"
> +      controller.
> +
> +  usb-controller:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the USB controller whose role switch receives the selected
> +      role.

This should be a port instead. If there's no mux, you would have a graph 
connection from the HC to the connector. The HC and connector nodes 
should be no different here, but you insert a mux in the middle.

> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    description:
> +      The two connector ports, each with one endpoint on the connector side.
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: First connector.
> +        required:
> +          - endpoint
> +        properties:
> +          endpoint:
> +            $ref: /schemas/graph.yaml#/$defs/endpoint-base
> +            unevaluatedProperties: false
> +            required:
> +              - mux-state
> +              - usb-role-switch
> +            properties:
> +              mux-state:

Don't define a new property similar to existing one (mux-states). And it 
is strongly preferred to not put properties in endpoint nodes (other 
than properties of the link).

> +                $ref: /schemas/types.yaml#/definitions/uint32
> +                enum: [0, 1]
> +                description: Multiplexer state selecting this connector.
> +              usb-role-switch:
> +                $ref: /schemas/types.yaml#/definitions/flag

Already has a type.

> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/$defs/port-base
> +        unevaluatedProperties: false
> +        description: Second connector.
> +        required:
> +          - endpoint
> +        properties:
> +          endpoint:
> +            $ref: /schemas/graph.yaml#/$defs/endpoint-base
> +            unevaluatedProperties: false
> +            required:
> +              - mux-state
> +              - usb-role-switch
> +            properties:
> +              mux-state:
> +                $ref: /schemas/types.yaml#/definitions/uint32
> +                enum: [0, 1]
> +                description: Multiplexer state selecting this connector.
> +              usb-role-switch:
> +                $ref: /schemas/types.yaml#/definitions/flag

You've duplicated everything from 'port@0'.

Rob
