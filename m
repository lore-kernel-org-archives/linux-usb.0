Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270348;
	b=o1V424U0cQIpe3j5Y0dJRpuZtjQe4lyPlFSzEioB8M/Z/mD9JexusSHnSbOwa/Tlek/d
	 GcZ+6vHolFhT6MQysyrKesgPRVYmrvstzltNkGIKbF9x9vugJYFcRp/9OkP+DueGHA/zk
	 UQBlR8ewwV8XRvl6fb5Q36ORkuUkVqrr/cbptVu32jqRADqMdOYOfkZGLkd5+xJiKp671
	 Mo5yBxGmDavAZu3o5XEESPMqRZOeiY8qHIMB5n94cqJVeUIg+IO6wYgvWWmcN0JwiL4Ew
	 mwUAthmRS9/Sb3QufpKmbwatoxfip0Dwj14nGidNsyfcr0jGWDKAJ2pvQzjQ+nfs8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270348;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=FvuEG7lbSwtoWEq7u6rqgod2exfQMcGr8zD0KsN6mcE=;
	b=2UKtRBdlBLIpvRN6pBd+YJqrKrNHCwx2SoIuw6traXN2qVRu7rSTzh7cAcaXarwxeoOU
	 qOOz1TKJHmbVQ+iVQLxgZUg7n5Ga+vaJwWk5NT+BeSHh4QfwDGSpxnSqLhttgpwGPcoPk
	 moHtEmNyoVgy+eWGf1hDgZMWAMogSWksCuh0CpZcVW9e4fW1BoRfso0zw4JF2AU1gvYdd
	 0FgwelXkU6Eb6+rdzSU8vSYCOSci7Za3OgL5NGouhaph3/z7hltdlK3p5UYme7QOfnTpq
	 5SPmJxNhPLTaC8Xiq1m7LWwZXWosjYPvwg+OUobcADl/UTyk89A54WY3w6o3HDE9inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C702606A330;
	Thu,  3 Dec 2026 03:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C702606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3iJkI6RBrTeZFAg--.18633S2;
	Thu, 03 Dec 2026 11:59:04 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] usb: xhci: report USB2 resume-exit timeout as an error
Date: Thu,  3 Dec 2026 11:59:03 +0800
Message-ID: <20261203035903.69757-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <47d81805-8975-488a-8632-cac09b4243bc@linux.intel.com>
References: <20260623140503.87226-1-pengpeng@iscas.ac.cn> <47d81805-8975-488a-8632-cac09b4243bc@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowAB3iJkI6RBrTeZFAg--.18633S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYx
	BIdaVFxhVjvjDU0xZFpf9x0JUsiSdUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Mathias,

I don't have a device failure that this resolves. I missed that this
is the root hub answering GetPortStatus, not a resume callback whose
caller expects a timeout error. Returning -ETIMEDOUT would stall the
request rather than report the still-suspended USB2 port.

The disconnect and end_port_resume() cases you raised are separate
from that return value. I'll drop this change.

Thanks,
Pengpeng

