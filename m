Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179437;
	b=PNBPzS8qcS3RglnEJcs5qTglBCwGr0Exu0F8ag4EylKb7/jsFdrHFOT0F9mE2GPkmz2W
	 9WMRQf6GZ+Xd1Wi6ui/AzzcpDJ2lsxaVxsc/ZEq7hvKLy+opWRWAfjyl3iiucAZ6DTa4u
	 VPLO6zjCBUAIUCwsf7gim6X7yz56A/VzFdoyu1Li2kSBdEwMX9InjhoUKyG7P9rlWuwZf
	 XOeYKxbTYp4bQ5284gg1aH7btpJLPuF8oGgGpcQQjoonYHYqQcBMlHFt7KmCY7Pv6Ltxy
	 fO/6r3lGhYC8R27jaMiySSC0c2jK8r5hbyVnZqgz6zPe2G/U3MYW7Iyv/5AuMLIMYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
	b=z0BULnAnmpOhrKFyI2T4d9KZ9ZvY4z+kTPp2vwTNDNbArae/t0x4N0ooxzp04xSwaqav
	 cYembPunlvUXGlb/awacmTXIfDCCS+pT3AsX9FCXonB+LhMVZuqQ0KdPaLz2QfZZkdDFU
	 +c6dsqWrtSl5GDDubDa9Lt91Wh9puRx1QJ7sHVXqe/5rcMBG2+FWv9lCbnzsA1aWk+7/9
	 PuOe8BVZCGKa/NbIJN9uZ7y01VKYpnALYQX5QdKI0bFluClMyFcLN7zxgfVCqoY0tMD25
	 vyxFt76nv8ME3R5qEdukgVk3J5QYgdHnBxdMOV8VzFmnHvnPNc6suIFSd88Vxekc1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuWCMp53;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoD1+f8q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59C6606A32E
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 02:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59C6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuWCMp53;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoD1+f8q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NXaCE591119
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 02:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=; b=DuWCMp53BLRPBqA6
	QoUioT1ALTwFkjxrC75Z7Rr+dTAW/bYX2+jWcEPsK/ac/uTY6uG6o+b+ywP5KrJr
	Pjh0FlLIpAFHn7HuK3MWQC1cUQylqQjp6KnY0hw4p/MqqJhUi2rlcUeoDU2p3076
	fh6uHOT/P2lRbnkdixv+rYPcunA7HdWo9G7cnqBlmONeO2JKNKCTUBuumuOn//E+
	IMK7U8IHkYZTRFZOZk9uO7faqb3lTbxdPJshYIL+uRSmlIp2jGyRqzIgLsGoMHbt
	SVVyRqzRp7+eFLzFoznBSZKBJDe6uMwn+SCBBZb+hbr+T0z2+ebsd8t9IvLtG39d
	Z9KYpA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m89b2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 02:43:55 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso521062c88.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 18:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796179434; x=1796784234; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
        b=LoD1+f8ql0DI2A1mduQDcTe1+jP4klcuHzV9wy41UJTn7E3Xp2iHQmEipTxSH5FC00
         NUKCSHHjVr4BNPO0EjgcWoyRaAV6p9G08kePDpz2jX+Yag0prR+9oW4yODHArKEyqdPw
         VcjT/6BMfBiPzASEYltm1vVibICJgz57ss839YtCuz6iKSw6pnTbgr5OnnE60O4bza6E
         7aRzziPqrByAXRPvTNYg5I0V/hAKheFjH1d7w4wQW+Non8nDBHg6hwThmqsnjXFG3RUY
         LwUbPEAKuhV4RNA/7R+9AZl5zbNv/0J4k+1qirZQOnR+erui43WiCU1owDYmZkjGEnWZ
         SyFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179434; x=1796784234;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tKyk7IEtQyNrk7AIm29TXshGbJjnqG5Dga1/MnODXQU=;
        b=04lciRz3mTK7ExsOewBItaxUhK2PZX/6REacrCZLMb8RSbss/UlSR2rXeN35yTf//J
         PfCUErQ+n8An+H0MlAq4fCBAUd0rLHIS4WT+oBAgKtUWnlOo8gszD5rbquMd3Pg0MB97
         Xa99zgzT7/kUlAvxB3mSVWxdCo/hbJ3Za35Y8XmMrG/fMrYTmzdsGRuKc/zf83N8boz7
         fpvZURD087vVCtY9pML5/ITCN68wdV7ZJnba+7sYK5fWOo2BRYt7AuPf5qRM6CojR63z
         7IGKpcQjxk2UBFhgY98oPEe/mQzDG/fNOlHCe0Y5VGAgVzmEW9gRQDAczzf2anGfUaPO
         tmgA==
X-Forwarded-Encrypted: i=1; AL+hErHNt16knUA7ro4dTsAsMdDk6uOTQTUlk1Y1xafvrNKxfqm0VEykLtK8DE5IrGZFjkS0OXb1rtKChrs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ug0UC2mjdxFKD3Z5XXuYll9TGpqHOVf6SEEBBxJgMMAixG8+y
	iD3/P7TNvvIe+6xvsNUqQMvMcV+2f8KzB7y14sY3+XBsuB263AXjd6UCVQixFvaw1kgEz/MKWV7
	rCP/6FiJlXqi9Ow7zEKXEMRAm+HkfRF5QBstXWK02txvXC+0EwUl/uOgoTxQDm14=
X-Gm-Gg: AZFdTZc1u5U18pK1Nwhwxz8IyC8Y2erxbWp6q8RxtBBVZB6c8e4seM4Qee0QT85qwOR
	twpL2qhbyLho1qkIgX1yP6QG17EpMNZgWOoTw/IOiwjxz1vDxK0qY6nmyeHSjhugwprzTi6qDNU
	kV1Uia98A8jVLO4rI6sKvUYDuBYGH/pGWoMeNazt/Bt+Qb53alFa2BBjcMFSRZr2yGSupBNpCmI
	B9UG2RjT6yBcKx/8kN5wwBQMW06YpHKrKcCL9PEJUXufXmeHq0Mrh/fEYx4Ky3H07YckvxZKk0L
	r4+NRISQWuJFLv93VgyMz+fTKt1zeKiKSDD4zZLtOdQ0Zk+AZ5gKjxfpythnTD0qVrux+1Rz1H6
	uouWDLIvLwLC+T8ZtQ2/VA//iXj6rLUAZft5BvJuWFV8c/sqVBm4DabrnPEHN+bSS9x9z2kUcqg
	2Ij1ZQtCaaUMp//iuGFrN8
X-Received: by 2002:a05:7023:a47:10b0:1b5:c3a2:fe2 with SMTP id a92af1059eb24-1b5c3a211b2mr1882671c88.17.1796179434039;
        Tue, 01 Dec 2026 18:43:54 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:1b5:c3a2:fe2 with SMTP id a92af1059eb24-1b5c3a211b2mr1882635c88.17.1796179433344;
        Tue, 01 Dec 2026 18:43:53 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm91573305c88.10.2026.12.01.18.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:52 -0800 (PST)
Date: Tue, 1 Dec 2026 18:43:51 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Val Packett <val@packett.cool>, Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
Message-ID: <aw-F59JR3R6mpor8@hu-petche-lv.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
 <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
 <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bd837393-0a50-4239-a80f-876345aecbf1@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMCBTYWx0ZWRfX3Zbmzu3XH9me
 WsWIBpQYzPisXOutrWFNSOFD5nyxx9ch06zCLfjuWRtbqsAUu0AUJ08sIlX5pNgj9cOUx+asonI
 Aksm6nlFdYmaet65JkdfEh9alkOhcGc=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f85eb cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KCRZXUQsBYKcnWTNLfwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: fkfQh0X0UmbSf710v7OUBo03sXzUtGBK
X-Proofpoint-GUID: fkfQh0X0UmbSf710v7OUBo03sXzUtGBK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMCBTYWx0ZWRfX3AYR7/IPpp6Y
 Wn2tguPDdsznwfCdZ6WY38iOiH7UaNaZ2CK+s3e9kG8EHtkp2GZ6+OznXBndnBaKeVHAFvsXbBN
 LtV9cSiCyskv26H55N9Be+yaPEtA0VOH3MWamGhoWY59zRMDkrWD5JHtcR2x+6p0xr8wD0dgPdf
 I8Wm7BxIDD3CRpPqYcOQZnC9yO6N5SRtmAEVDWft854shRZKRZKdXfqY5ovDPRMdMte8282EdbX
 H9bCdvY64T3uz9LGH7lcJE5qE1l8WqZM+VfRbjXt44c3BceSgtRmRu3+CUh94k0JrB2UJZYHeQt
 Tso/gueJIAfvbfeqOZdOYm/j0PJbiON9SNbN3UZxcyG4ih0esD8cVJpVVk7lz6/N0AiYnVu0XNw
 vw79QE+CzZrL2Jnf6fc/oiW0SENB0t/7WOeYkz6gpRgjqQlYNDNxs/QQz0lUxeBO0SIPSjz4Uuu
 XGF9h+dEHNE7zJdCITA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020010

On 26-12-01 23:51:17, Krishna Kurapati wrote:
> 
> 
> On 12/1/2026 11:28 PM, Val Packett wrote:
> > Hi,
> > 
> > On 11/30/26 2:41 PM, Krishna Kurapati wrote:
> > > In host mode the actual transfer speed is not known at probe time. The
> > > DDR interconnect bandwidth has historically been voted at the maximum
> > > (SuperSpeed) value unconditionally, wasting power when only a
> > > Full/High-Speed device is attached.
> > > 
> > > Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
> > > devices directly attached to the DWC3 root hub.  On addition, inspect
> > > all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
> > > SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
> > > bandwidth. On removal, drop the vote back to the idle/unknown level.
> > > 
> > > [..]
> > > @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct
> > > platform_device *pdev)
> > >               qcom->current_role = USB_ROLE_DEVICE;
> > >       }
> > > -    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> > > +    if (qcom->current_role == USB_ROLE_HOST) {
> > > +        qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
> > > +        usb_register_notify(&qcom->host_nb);
> > > +    }
> > > +    qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> > >       qcom->dwc.dev = dev;
> > >       probe_data.dwc = &qcom->dwc;
> > >       probe_data.res = &res;
> > > [..]
> > 
> > Seems like it might be registering with a NULL function ptr or something?
> > 
> > CONFIG_DEBUG_NOTIFIERS's `!func_ptr_is_kernel_text(nb->notifier_call)`
> > check fires when busses are probed upon booting:
> > 
> > 
> > [   17.606811] xhci-hcd xhci-hcd.1.auto: xHCI Host Controller
> > [   17.606825] ------------[ cut here ]------------
> > [   17.606826] Invalid notifier called!
> > [   17.606833] WARNING: kernel/notifier.c:80 at
> > notifier_call_chain+0x80/0x1b0, CPU#0: kworker/0:0/10
> > [   17.607029] CPU: 0 UID: 0 PID: 10 Comm: kworker/0:0 Tainted: G     W
> >          7.4.0-rc5-next-20261130-uwu+ #250 PREEMPT(full)
> > [   17.607034] Tainted: [W]=WARN
> > [   17.607035] Hardware name: Dell Inc. Latitude 7455/0FK7MX, BIOS
> > 2.13.0 09/19/2025
> > [   17.607037] Workqueue: events_freezable __dwc3_set_mode
> > [   17.607045] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS
> > BTYPE=--)
> > [   17.607091] Call trace:
> > [   17.607093]  notifier_call_chain+0x80/0x1b0 (P)
> > [   17.607097]  blocking_notifier_call_chain+0x4c/0x80
> > [   17.607100]  usb_notify_add_bus+0x28/0x40
> > [   17.607105]  usb_register_bus+0x88/0xb8
> > [   17.607111]  usb_add_hcd+0x144/0x4b0
> > [   17.607115]  xhci_plat_probe+0x4f4/0x6f0
> > 
> I did hit a NULL ptr deref when I was testing this but i fixed it before
> sending. I did test this on standalone (dr_mode==host) and (dr_mode==otg).
> Will try to repro this particular crash and fix it before sending next
> version. Thanks for reporting this.
> 

It probably dues to Bot's comment:

- [High] usb: dwc3: qcom: use-after-free of host_nb on dwc3_qcom_probe()
  error paths

If the 1st time Qcom USB probe fails, it leaves a stale entry for block notifier
chain, and when the 2nd time Qcom USB probe executes, it will visit that
stale entry.

-- 

Thanks,
Peter Chen
