Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523568;
	b=ttA8EKdxSQxEU9HClTykG0+WJwei/532vzYT5cSIimlwJiHpRexAdAMTi7Zr8juhmCqz
	 yIsheDfsqrJETPjK1B5mbwN5wnrccT6PuLoTQakkJeHiq5vwRFVgpcHZEKTAAf3opgqOz
	 lWiRl355FjDiOqb7cxI0pcD0+v/t2cpOGni/a73zXRrCF52EB7pFotOuAqZCgAPMG2qOX
	 Y2jry2t0aOLqjf4sXa4hU6ZJCVV5KcZp54HgJxiw63eJWC7jN3dTm3qlSXiMm2BoYV0yw
	 77hW8Mnw/fRxU52Vu5EfVWrP97hGjhC1fJnDM7fHetUFZhp8zt3L2SPXEfdIojfB4vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523568;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=u9pgDVB3gGd/fTiEJkNL+CB3dW+ztr01f3Y0FYzHCro=;
	b=JO8irUqpxbhuLdbzo943Nmb/RPmkbHP97kDJx5nxlOYRZKOODSR88oZHSRquhFnTKbQu
	 7UfsAUKMdBuArGuMbI2vywts7NmDUSuDhojtkbATtBw3WWjIKn4nQGQenZ5cBu5ndzbZx
	 Xn3RXuimr28cQJ1VZiUKNd5tHz3Iaa8Ydzh/YGbhyOYBV8m8yQhSuX9E234LPJpmIAGrx
	 SHYM+tKHhcKSCw+PujOIWPm2mfkQgRfq6lYlx1SoK5wmOMgZnM+y0V34H9B+wGgc65SzH
	 wAb+qCLoqyQuUHXuaG1wz0fDu498d5V8jvUWxVubxbdv7fR9fIENE+0v4kIybh595+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09F0C606B7EA;
	Thu, 17 Dec 2026 16:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F0C606B7EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=u9pgDVB3gGd/fTiEJkNL+CB3dW+ztr01f3
	Y0FYzHCro=; b=cvZek9nlCk6VrIDNBd3OuIac0bQ1RvWkE8uX5gfXWpRobldRHs
	Be3yGVplh641JWDnZudQj7pEWWbyHSRZCG/hgEIW5HxLGgyBnJ0TRCQcRnvXEM+N
	tbe4GmamkURgsfieSbMkHg16bS0JM1AtiSSu5Gtm4Q9f5j5Y0khDgsJ5o=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4410:2581:ada3:73bc:bdef:7644])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGb6JSCCRref0CAA--.9812S2;
	Fri, 18 Dec 2026 00:05:39 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: vineet789thakran@gmail.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tkdkei@outlook.jp,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: Re: [PATCH v4 0/2] usb: gadget: protect configfs strings across bind and teardown
Date: Fri, 18 Dec 2026 00:00:56 +0800
Message-Id: <20261217160056.402407-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
References: <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CM-TRANSID:BrQMCkDGb6JSCCRref0CAA--.9812S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYE7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Jr
	0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r1j6r4UM2vYz4IE04k24VAvwVAKI4IrM2AI
	xVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20x
	vE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xv
	r2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkIecxEwVAC3wCF04k20xvY0x
	0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZE
	Xa7xRMXdbUUUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUKEWsj9gESeAAAsK

Hi Vineet,

Thank you for reviewing the series and for agreeing that it should replace =
your v2 series. I agree to credit your UVC string-ID lookup contribution in=
 patch 2/2 with a Co-developed-by tag and the matching Signed-off-by tag.

Could you please send me the exact Signed-off-by line you would like includ=
ed, with the full name and email address you use for your sign-off?

I will also carry the two Fixes tags you provided and Cc stable@vger.kernel=
.org on patch 2/2.

Thanks,
Haoli=0D

