Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503295;
	b=WBReXNjYhezh6v4H998VeREMlEcXNBjKhhg3N9/vywPdBktdbtmZAylxzBnYVZ/REYqc
	 jxzMjb+G+SWEFI62mQhtkjbvf9di/WEh5iVJCSCR+cymsOq7y7ivmXVPzRb/59loKlyEC
	 ZbrOCPDfc7nHcNuouRMYuGqWFnXfuqe6Mo6pw/Z8LdslhzG879+5dvm6gFjwPkFrocxyn
	 AqsXn9wthduoXbUQGlbNv+FHJ/II5nJgnDiJ8mWsEfns3LzvpSiX9EA1Rs99KTNGYS82h
	 etYs1004LLkBxbQPRuAguafQJRvDtlB6fXNegtkEBnDG34fb7L8g81C2JOOpbPD4Zjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WNHNZMrN3JHHnMU9SsBj5tOouRsHj3lpKbSyNo8otIw=;
	b=fTDFno9ikBgatNqBZ2ui3p/8t/7n3GJgsJUiRRr9BiTnvJ540CqLocPRMdtNKQAwlwEX
	 tOKDkgJhpkeD6BbOcBS26AxvP/D1v85gOa5dh1h1smEiD45bkag+7423JElL/cmp1u1rX
	 XZ0D1CDg1mdADFh6Cgczn3ToWeFPpoOLC8IQhe9+ARnPpzOnY7tEGUMsyjxlNb6H/xN/a
	 cw139FqMcOZ6ZE7Rl1AMaIbC0eM9gvAtHXdX82iWfTDhhkNDB25q3z1ciJUFFFutkKNuD
	 cGtiLqzP9kUqhtUcov1IhkfQlCvSBVOSGFc6iJ2V4IaUoMsnzCAzGtGPG5WZzb7yyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Vmv3xwSh;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 786B8606A31F;
	Tue, 29 Dec 2026 00:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Vmv3xwSh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=WNHNZMrN3JHHnMU9SsBj5
	tOouRsHj3lpKbSyNo8otIw=; b=Vmv3xwShSe6UWbPjoUYRrIxhpQPYJTC9SkCXc
	Onm4WGT2+Xe4zTKbFyecKc5UbTmHDMcMM5+sBxKzpoZlEED5VaRxvJrKze0ReVU8
	LJrUSPwlt9URxnxdaj9uUuzCrfe9wasV4EsUXFamAIAajSZS+trINXz/phNNGiXG
	ol9M40=
Received: from [127.0.1.1] (unknown [114.214.181.160])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAntEhq+zJrLAKoAQ--.787S2;
	Tue, 29 Dec 2026 08:14:34 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Rob Herring <robh@kernel.org>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
 linux-usb@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, balbi@kernel.org,
 heikki.krogerus@linux.intel.com
Subject:
 Re: [PATCH v18 1/3] dt-bindings: usb: add USB HS connector mux binding
Date: Tue, 29 Dec 2026 08:14:34 +0800
Message-ID: <179850327448.277783.9274545052695610851@mail.ustc.edu.cn>
In-Reply-To: <20261228160900.GA437253-robh@kernel.org>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261227020050.679134-2-xiaqinghuan@mail.ustc.edu.cn>
 <20261228160900.GA437253-robh@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAntEhq+zJrLAKoAQ--.787S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4rGry5Xw1kuFWUtr4DCFg_yoW8XFy5pF
	W5tFs7Ar4DWFW5C3Wvva10ka4S9an5Xr47Ja48Xw4UAayYg34UXa1xtrZYvFy7Cr95Za4j
	yw1Yqa1UXan3u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxU2wIDUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sxn6iBKwAks7

> What h/w is there that's a mux and not part of some other device or 
> doesn't have power supplies? Please point to specific h/w.

Lenovo Legion Y700 Gen 4 (SM8750): two Type-C receptacles share the DWC3
controller's HS D+/D- pair; TLMM GPIO 29 drives a board-level 2:1 switch
between them (node binds the mux + connector role-switch driver, no supply
control).  GPIO 29 follows the receptacle; both enumerated in host role.

> This should be a port instead. If there's no mux, you would have a graph 
> connection from the HC to the connector. The HC and connector nodes 
> should be no different here, but you insert a mux in the middle.

The rework drops `usb-controller`: the controller's HS endpoint connects to
the mux's upstream port and the two connectors to its downstream ports, so
the controller and connector nodes look the same as without the mux.

> Don't define a new property similar to existing one (mux-states). And it 
> is strongly preferred to not put properties in endpoint nodes (other 
> than properties of the link).

`mux-state` is dropped in favour of the existing `mux-states` from
mux/mux-consumer.yaml; the endpoint keeps only the graph link properties.

> Already has a type.

`usb-role-switch` moves out of the endpoint and uses the existing
definition in usb/usb-drd.yaml instead of a local `$ref`.

> You've duplicated everything from 'port@0'.

Both ports will share one port schema definition.

---
Prepared with an LLM writing assistant; the hardware facts and the binding
decisions are mine.

