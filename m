Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041611;
	b=SKfMznm/j/3vVDuWAyiwIyrKXW4UAm+UyfryMzC0a5jQgOKYN9OE2UXtKywie7VYuOMW
	 hJu1zAepA5dd19LfQBKKRod1Hg7lEvIrQsRpkOlLCibE7TrorATjkvO2S7pzSaZPY0BXO
	 UWVszoFyRLioP9fpOjGEoo9GtEjM5grZi9r3hCGMur/o59/ZueoHBzNWeKKhS5uwFZEz+
	 zMOw1g5jDJM3zyDbAP9ILUa++/u7XgqV+fWyUpJaCEffCa6JG7Rrxqg3yFUJKz7zoVidc
	 qXecvZmdDWJxGTs0bcasz2DBRtQ6dOo9UtYgTzKVwvaEnMQB8S4wTtb1yazpSrFUK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WDCgZQ8zv9WPz3pLCY2fO8ZmGQARcS7fR0VZ6CuliTU=;
	b=XcaEizHij+zEs6p2NDQoO4TKcPUOOjmfIT0XRd6uzmpymnvM3sRddAHmCX+3iUde8jKA
	 9DKia/JM1Cnnocof/+y2/CSuruwOcv+CysKwxgrqDQO2a4dZtJM5UNWv1VrttyvMgwykQ
	 bROnv/AnJKqSaFf+S6fwOdbCPGabBmIW2a9YiGp8FQB11n+RcwCPSlvEuKwD9CCFJabbJ
	 g160xl5B2No0teokZ+iuBkA/FaykAAzZG55CF1w7ILKuwLzKYTTAVRqhlDWIvhYhjraUd
	 PNAV5JvStBm9DkRjfiy00FBHLVPc3SNSrSYlqzIXd49S2+bCxCXr6fE53Semb025xZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QoANMzAO;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD74A606A31C;
	Mon, 30 Nov 2026 12:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD74A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QoANMzAO
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Z4Et2756673;
	Mon, 30 Nov 2026 12:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WDCgZQ
	8zv9WPz3pLCY2fO8ZmGQARcS7fR0VZ6CuliTU=; b=QoANMzAO7TnsokRVLfX2xc
	R47PgSzpISJy2odnwH9POZ7pmxSXyqVeATkawrK8LinGeOiXtYuph7sEurDaOKgK
	jZQG5JI4aFx7zN8s7vIyFnbMfGOFoyKmfcSXFWDd0zawIjkMlwRTiIseG0ngrzVW
	8JJYN9Rq1JR+7J+EsIzbkyWSEZ7e+AaKQBifUziHba4N6cqFvKuec6OzuL9gT8Au
	m/fwVRNZOJTdtP+kLShyjRq5wK+6ygQFDX+0gZb7mfcltbDS6aytxYbRnlgNgwaH
	gTB1EHvtGRdZV1ocaAGYjzX2JJ3483fCgzVulTMRqe701sFvF7crZ332+bC/29qg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7mks-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:46 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YHF14042840;
	Mon, 30 Nov 2026 12:26:46 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxvk2u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:45 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQijk47120822
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:44 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E51320040;
	Mon, 30 Nov 2026 12:26:44 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E9AAB20043;
	Mon, 30 Nov 2026 12:26:42 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:42 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH] KVM: PPC: remove unnecessary #ifdef
Date: Mon, 30 Nov 2026 17:56:41 +0530
Message-ID: <179604151705.510846.7331782709511863584.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261120133413.475489-1-pbonzini@redhat.com>
References: <20261120133413.475489-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXz4mKXoNjqurN
 5yyvz8JEgIU2skG4yG9Flegs1Dt3x1Yux2OT8Au+jFNwmmkm40AnvV/4UxreEwTYj+wmodbhTXg
 1Rfqj6ObIoBc/vzkVIhveKcw5aptigU=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d6b86 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=mEk1iIfArkUFCtCuhDEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX93FieAS/YK8a
 +xMkYmqfJJKTypFAhFTRHuoVdLruzBknE5WrqK+IkCF/tKAYi6nuYdNcEJE5wO5US+QXbHmfSsi
 thR2/7TceP1/lJXznJFUw2S41+Gs6LQuaFN6vY+7ZpgnJJ1hvkj8RsqgmayfxZCBag0QFrcLFaL
 UXMSomscDfuw4aMIdvsGG0UsqAO/M699B0/WKOgYMyUgGW9AuGqi26rb/7Ej8TbHEWqAvv0z+m8
 LNTOGHFokL0i7JcIuxsTLnoTvFS1ECdbPuYhGZ/U57K3gWyizGYgaezOhDZ1akNTodnGMBf7JOY
 k7i9/YDy2vbE7GV4K5gbcIBT/+UlEEdn2MCHRlqm85YwiYwKFOulcBbEE1y/V4Jhz2hdp8/tu8L
 A0MWOl3heOAFUxd0Of0qiWIWS5nxt0aWamkNnfitTWwtDsrcEulLbvkdaO9sl0bXb513JeMygNr
 IX9HYP3W9CHAEV/UB+A==
X-Proofpoint-GUID: cS6ZC020DrILJAko41RLrd9USqswog1r
X-Proofpoint-ORIG-GUID: cS6ZC020DrILJAko41RLrd9USqswog1r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On Fri, 20 Nov 2026 14:34:13 +0100, Paolo Bonzini wrote:
> booke.o is only built as part of kvm-e500-objs (which is conditional
> on $(CONFIG_KVM_E500V2)) or kvm-e500mc-objs (likewise conditional
> on $(CONFIG_KVM_E500MC)).  Thus, the #ifdef in kvmppc_core_check_requests
> is always true.  Remove it.
> 
> 

Applied to powerpc/next.

[1/1] KVM: PPC: remove unnecessary #ifdef
      https://git.kernel.org/powerpc/c/a772118ace8f1e53b237f550a38b92348a2666a5

cheers
