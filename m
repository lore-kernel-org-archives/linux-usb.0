Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416530;
	b=wscc1Ry29rgZOYv2TlDMX0DFg/pOIr7/I3naWHbKoTLJ5QyHr74bGBF/KydfU3kGUh5T
	 wXRn6jwwvzEaej7riybtOcw/h1EXUpfWgME7R+69gMCebOq5ItxQK0HOSAIhJadkoE9qR
	 80P4J4IKw8TukP/s2pDQ5EkFql9/Q8NVRHIwpnOBLClMJ54vyXeqxCwKJSNQYAn1L/TTU
	 kA75xfeG/R40SFvR6391ndZuELUU9Aur6o2eL01ZiBuUozBE99hLhGDfkEM/wiQmfTber
	 ToJY0TvaeqkTJso43vEOlvZAn0NxwTL5OUMKUWaJR1CfIyIl6ucnTv2iMtnFTaw6l7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416530;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rchMQDPcO4ZPM3s3WuVVm1cvK5jYFy/xgtkbGEycm/M=;
	b=k4peBCfVjkANIiIK7XvhfcnbprUAmTsy5HFHK4LK4KkMtCjWyu2AYZayCXzRypiGoDn9
	 cdRYN3KQfAMNgcYh+GeJ38dUCjH+sfFG5th+xuSen8APXWR6JlvvbS9MUQfnKVub297E1
	 LKEZJtaZH8CIUREjW2Kmoq8jbXlXfFEGJ4QWIo8EM2BvFWWJKdgqB5+rc/EToT/yR2NX4
	 hdhx/i5p9Rgsfb8/PchnttPpVpFQKnVkvGKECQmIyflYTC5OF8jfjF05Q5Pv30TA/dONn
	 9IwXn57apKb98VQ6Kf1vPChL6ja80qt06ygqxSk3pIpPbQSiu6yvVSve7I5OVsYH8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=U3praqF2;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9072A606A31F;
	Wed, 16 Dec 2026 10:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9072A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=U3praqF2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=rchMQDPcO4ZPM3s3WuVVm
	1cvK5jYFy/xgtkbGEycm/M=; b=U3praqF2qd8xm5p0qX6A0X2tBdye/bDj82QWe
	YwJU7Yvqkw75BtLuVURFVrFX31u14q6tZ1gFVkJWtgi9wJk5K2N6wb3AKRt7tQw0
	p/RAMzM05zuYvdWzElWZPAClI0TWT1hlkAIQWKKgtkF0IL8yo1xGpX07vNfYv4jp
	Cq6Giw=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB3AEVFZiJru_BsAQ--.174S2;
	Wed, 16 Dec 2026 18:21:57 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one HS data bus
Date: Wed, 16 Dec 2026 18:21:57 +0800
Message-ID: <179741651757.1960954.16349034616052317199@mail.ustc.edu.cn>
In-Reply-To: <ayHJ_BFwMt5vPJWV@vbox>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>    
 <ayHJ_BFwMt5vPJWV@vbox>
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
X-CM-TRANSID:3pYKCgB3AEVFZiJru_BsAQ--.174S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WF43uw4UuF47Zry7try8uFg_yoW8tw1kpF
	yj9rW5Kr4kAws2vw1xJ3WFqr15X3ZxAFW3JrWxtrW7C3W5Cw48XrWIgrsI9FW5Wrn3Za4Y
	kF92gr98uFy7ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8
	ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
	6WlJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaUf6wBDsB

> 1) dwc3 should not handle the receptacle mux. This should be done by a
> separate driver for the mux and the 2 connectors.

drivers/usb/roles/usb-hs-mux.c adds the mux and both connector role switches
(0003/0003, commit 4eeda2fc9); drivers/usb/dwc3/core.c, core.h, drd.c and
debugfs.c are unchanged against usb-testing.  Changed: 327 lines in one new driver.

> 2) The mux should be in its own node, not part of dwc3.

usb-hs-mux.yaml binding (0001/0003, commit f96cab2f9) describes standalone
usb_hs_mux (gpio-mux) and usb_hs_conn_mux (usb-hs-mux) nodes with port@0/1 endpoints, outside the controller node.

> 3) Why reinitialize the controller when only the port changes and the
> role stays the same?

v18 does not reinitialize it: usb-hs-mux.c calls usb_role_switch_set_role(ctrl_sw, selected_role),
which goes through dwc3_set_role() and returns at the same-role check in core.c:221.
Hardware probes: usb_hs_mux_set_role, usb_role_switch_set_role, dwc3_set_role, __dwc3_set_mode,
mux_control_deselect/select, dwc3_gadget_exit/init, dwc3_host_exit/init, dwc3_set_prtcap,
dwc3_core_soft_reset, dwc3_event_buffers_*; two swaps hit mux deselect/select and role-switch,
while gadget_exit/init, host_exit/init, set_prtcap, core_soft_reset, event_buffers_* had 0 hits.

> 4) Switching between the 2 ports was never tested. Please don't submit
> untested patches, especially ones this involved.

Both directions tested on hardware, boot_id unchanged:
18:03:40 long baseline gpio29 out low, port0-partner=1, udc configured,
high-speed; 18:06:25 unplug long; 18:06:27 plug short, port1-partner=1;
18:06:28 gpio29 out high, udc configured, high-speed; 18:06:46 unplug
short; 18:06:48 back long, gpio29 out low, port0-partner=1, udc configured,
high-speed.  dmesg: no usb-hs-mux/role-switch errors, panic, oops, suspend.

> Also, please rebase on Greg's usb-testing.

Patches on usb-testing ed33571be2468; commits f96cab2f9, 42deca406, 4eeda2fc9.

> Please don't post an LLM wall of text. Much of this can be trimmed to make
> it easier to read.

The v18 cover carries only the series shape and what changed since v17.

Prepared with AI assistance (pi coding agent); reviewed and edited by me.

