Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270277;
	b=GSU7p+smo5lWG7PE2/rEKRXhpWtIGKwNrt6sksx/kwcaTxsIoGM9KVmt0Ri3eo2TEpb+
	 uBgwWelswRnQgBzF3ufOYPLE/ZkGSvEMdBrXZZr7zpNdLeTWk+QZGSN3vnUqckkS8ZCtX
	 XfB2vnHtzDYXDIbRFsoTDw80bWovoyB9kI+CqCKZX4mUs3xkloIkAj7ejNcbdL3gjmlpd
	 Esm/rsin+FMQ37wo/AxmJ6+RhmaABri35Wq3ABI72DwLkZyjCtBaod7R9khgGfHfXISmT
	 /VH4erEh7sdS7gMfcuGAPxfFPDm0glJAphCVowgIYYkWkRYcp6d4QDfDsWFQcF6J84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270277;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=346lT/dCX7ZSmJcH44Lw3nwRJ5ulemjD1GhWtVam98A=;
	b=GEb6b8v06GJsQbhwpRLpZKhs2GK8G/3H9AOU1fx8+68RfqwV6SwLZWD//c6Nk9oaohCY
	 9/gVyTlCcl0ugjC+dYBDOcgRAplYXm4WAKUN0k8R0meNYRAwy/1scVDgA6dOoJREe2nm4
	 EfQChWdDUM3/lCsJ7u7SHHc6fHUpXDCvPrPMP2BWSwLyOAZKcOWkidTeepOrFa1lOkF+Q
	 Xp0rxg5vENtRXPNk8qhbScpcUC3HFROaoyWyS3i7mkChPC1BIJ/1uRIOqsK5V8QWgswqQ
	 OSLzM/C6JS1hjwVHDtQxXNg9OKzBQdgZXZeNYDJQ+6tkpXHBMR3gkZaYcLQRy+i8k3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305AF606A333;
	Thu,  3 Dec 2026 03:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowABnOpvB6BBrv+FFAg--.52388S2;
	Thu, 03 Dec 2026 11:57:53 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] thunderbolt: icm: report switch runtime resume timeout
Date: Thu,  3 Dec 2026 11:57:51 +0800
Message-ID: <20261203035751.69041-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260623123603.GE3066@black.igk.intel.com>
References: <20260623061811.62475-1-pengpeng@iscas.ac.cn> <20260623123603.GE3066@black.igk.intel.com>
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
X-CM-TRANSID:rQCowABnOpvB6BBrv+FFAg--.52388S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYV7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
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
	BIdaVFxhVjvjDU0xZFpf9x0JUD-B_UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Mika,

No, I don't have a failure to report beyond the timeout itself. If
the device was unplugged while suspended, there may be no firmware
notification to wait for. Returning an error from runtime resume in
that case would change intentional behavior. Please drop my RFC.

Thanks,
Pengpeng

